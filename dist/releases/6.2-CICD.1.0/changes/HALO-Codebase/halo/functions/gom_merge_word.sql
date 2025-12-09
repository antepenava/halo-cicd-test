-- liquibase formatted sql
-- changeset HALO:1764246097037 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_merge_word.sql
-- sqlcl_snapshot src/database/halo/functions/gom_merge_word.sql:null:a6384850dab03885456e0c26e1baca6fae030024:create

create or replace function halo.gom_merge_word (
    template_id   in number,
    merge_data    in clob,
    merge_format  in varchar2 default 'application/msword',
    template_blob in blob default null
) return blob is
------------------------------------------------
-- Purpose:            Merge template placeholders into Word template (word document)
-- Input/Output:       template_id: ID of the template to use in the merge (must be stored in GOM_TEMPLATES)
--                     merge_data: JSON formatted placeholder / value pairs
-- Version:            2.0
-- Changes:            1.0, 2018-02-03 Created (PSP)
--                     2.0 2019-08-01 PSP: Added closure of http request
--                     3.0 2019-12-28 PSP: Removed double entry of temporary BLOB creation
---                    4.0 2020-09-02 PSP: Added template_blob
----                   5.0, HLP-8994 2024-05-04, Emergency patch of file names to ensure uniqueness when sending to merge server.
----                   6.0, Commented as part of HLP - 10833 , 10965 testing
------------------------------------------------
    req                       utl_http.req;
    res                       utl_http.resp;
    url                       varchar2(4000) := gom_get_common_profile_value('Word Merger', 'URL');
    env                       varchar2(1000) := gom_get_common_profile_value('Environment', 'Unique name');
    name                      varchar2(4000);
    document                  blob;
    content                   clob;
    binarydoc                 blob;
    l_raw                     raw(32767);
    req_length                number;
    buffer                    varchar2(3000); -- OBS: The buffer is higher than 2000 to avoid ORA-06502: PL/SQL: numeric or value error: character string buffer too small
    amount                    pls_integer := 2000;
    offset                    pls_integer := 1;
    walletpath                varchar2(1000);
    err                       varchar2(32000);
    l_template_url            varchar2(4000);
    l_json_url                varchar2(4000);
    l_temp_file_name          varchar2(100) := to_char(systimestamp, 'YYYYMMDDHHMISS')
                                      || env
                                      || dbms_random.value(
        low  => 1,
        high => 10
    );
    l_temp_file_template_name varchar2(100);
    l_temp_file_json_name     varchar2(100) := 'data.json';
    l_temp_folder             varchar2(100) := 'halodocxtempfolder/';
    l_bucket                  varchar2(100) := gom_get_common_profile_value('S3 Integration', 'S3_BUCKETNAME');
    responsebody              clob;
    eob                       boolean;
    l_generatedurl            varchar2(1000);
    l_format                  varchar2(100);
begin
    if merge_format = 'application/pdf' then
        l_temp_file_template_name := 'document.pdf';
        l_format := 'pdf';
    else
        l_temp_file_template_name := 'document.docx';
        l_format := 'word';
    end if;

    if template_blob is null then
        select
            template
        into document
        from
            gom_templates
        where
            id = template_id;

    else
        -- Use provided template instead of the file in the document template repository
        document := template_blob;
    end if;

     -- Generate download links for files and JSON

    gom_upload_s3_object_blob(
        p_blobfile   => document,
        p_filename   => l_temp_file_name || l_temp_file_template_name,
        p_folder     => l_temp_folder,
        p_bucketname => l_bucket
    );

    gom_write_log('INFO: GOM_MERGE_WORD INFO: Template file uploaded');
    gom_upload_s3_object_clob(
        p_clobfile   => merge_data,
        p_filename   => l_temp_file_name || l_temp_file_json_name,
        p_folder     => l_temp_folder,
        p_bucketname => l_bucket
    );

    gom_write_log('INFO: GOM_MERGE_WORD INFO: JSON file uploaded');
    l_template_url := gom_s3_presigned_url(
        p_object       => l_temp_folder
                    || l_temp_file_name
                    || l_temp_file_template_name,
        p_strip_quotes => 1,
        p_type         => 'GET',
        p_bucket       => l_bucket
    );

    l_json_url := gom_s3_presigned_url(
        p_object       => l_temp_folder
                    || l_temp_file_name
                    || l_temp_file_json_name,
        p_strip_quotes => 1,
        p_type         => 'GET',
        p_bucket       => l_bucket
    );

    gom_write_log('INFO: GOM_MERGE_WORD INFO: JSON file l_JSON_url' || l_json_url);
    if document is not null then
        -- Create CLOB (allows > 32K length)

        dbms_lob.createtemporary(content, false);
        dbms_lob.createtemporary(binarydoc, false);
        dbms_lob.createtemporary(responsebody, false);
        content := '{"url": "'
                   || l_template_url
                   || '", "values": "'
                   || l_json_url
                   || '", "output": "generated", "format": "'
                   || l_format
                   || '"}';

        walletpath := gom_get_common_profile_value('Oracle Wallet', 'Path');
        if walletpath is not null then
            utl_http.set_wallet(walletpath);
        else
            gom_write_log('ERROR: GOM_MERGE_WORD: Oracle Wallet - Path not configured in Common application parameters. Webservice call may fail if using HTTPs.'
            );
        end if;

        utl_http.set_transfer_timeout(1000);
        utl_http.set_body_charset('UTF-8');
        req := utl_http.begin_request(url, 'POST', ' HTTP/1.1');
        select
            utl_http.get_detailed_sqlerrm
        into err
        from
            dual;

        if err is not null then
            gom_write_log('ERROR: GOM_MERGE_WORD: http request failed with error message: '
                          || err || sqlerrm);
        end if;

        utl_http.set_header(req, 'user-agent', 'mozilla/4.0');
        utl_http.set_header(req, 'content-type', 'application/json; charset=UTF-8');
        utl_http.set_header(req,
                            'Authorization',
                            gom_decrypt(gom_get_common_profile_value('Word Merger', 'Authorization key')));

        utl_http.set_header(req,
                            'x-api-key',
                            gom_get_common_profile_value('Word Merger', 'API Key'));
        req_length := dbms_lob.getlength(content);
        -- If Message data under 32kb limit
        gom_write_log('req_length ---- ' || req_length);
        if req_length <= 32767 then
            utl_http.set_header(req, 'Content-Length', req_length);
            utl_http.write_text(req, content);
        -- If Message data more than 32kb
        elsif req_length > 32767 then
            utl_http.set_header(req, 'Transfer-Encoding', 'chunked');
            while ( offset < req_length ) loop
                begin
                    dbms_lob.read(content, amount, offset, buffer);
                exception
                    when others then
                        gom_write_log('ERROR: GOM_MERGE_WORD Failed read. Amount: '
                                      || amount
                                      || ', offset: '
                                      || offset
                                      || ', buffer '
                                      || buffer
                                      || '. ' || sqlerrm);
                end;

                begin
                    utl_http.write_text(req, buffer);
                exception
                    when others then
                        gom_write_log('ERROR: GOM_MERGE_WORD Failed write_text. Amount: '
                                      || amount
                                      || ', offset: '
                                      || offset
                                      || ', buffer '
                                      || buffer
                                      || '. ' || sqlerrm);
                end;

                begin
                    offset := offset + amount;
                exception
                    when others then
                        gom_write_log('ERROR: GOM_MERGE_WORD Failed set offset. Amount: '
                                      || amount
                                      || ', offset: '
                                      || offset
                                      || ', buffer '
                                      || buffer
                                      || '. ' || sqlerrm);
                end;

            end loop;

        end if;

        res := utl_http.get_response(req);
        eob := false; -- END-OF-BODY flag (Boolean)

        while not ( eob ) loop
            begin
                utl_http.read_text(res, buffer, 2000);
                if
                    buffer is not null
                    and length(buffer) > 0
                then
                    dbms_lob.append(responsebody, buffer);
                end if;

            exception
                when utl_http.end_of_body then
                    eob := true;
            end;
        end loop;

        gom_write_log('INFO: GOM_MERGE_WORD INFO: data null here responsebody--' || l_generatedurl);
        if responsebody is not null then
            select
                jt.outputfile
            into l_generatedurl
            from
                (
                    json_table ( responsebody format json, '$'
                        columns (
                            outputfile varchar2 ( 4000 ) path '$."document"' default '' on error
                        )
                    )
                as jt );

        end if;

        utl_http.end_response(res);
        utl_http.end_request(req);
        if l_generatedurl is not null then
            binarydoc := gom_download_url_object_blob(p_object_url => l_generatedurl);
        else
            gom_write_log('ERROR INFO: GOM_MERGE_WORD INFO: ' || responsebody);
            binarydoc := document; -- Default to raw template
        end if;

    end if;

    return binarydoc;
exception
    when others then
        gom_write_log('ERROR: GOM_MERGE_WORD INFO: '
                      || sqlerrm
                      || ' Response: '
                      || responsebody
                      || '. Detailed error: ' || utl_http.get_detailed_sqlerrm);
end;
/

