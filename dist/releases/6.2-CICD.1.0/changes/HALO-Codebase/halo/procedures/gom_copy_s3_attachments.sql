-- liquibase formatted sql
-- changeset HALO:1764246463956 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_copy_s3_attachments.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_copy_s3_attachments.sql:null:91adb986c117885eddba33916e50d69cfacda855:create

create or replace procedure halo.gom_copy_s3_attachments (
    p_source_folder in varchar2,
    p_target_folder in varchar2,
    p_delete_source in number default 0
) is 
------------------------------------------------ 
-- Purpose:            Copies S3 attachments from one case (current revision) to another case (current revision)
-- Input/Output:        
--        p_source_master_id: ID of the record to copy
--        p_target_master_id: ID of the record to copy to
-- Version:            1.0 
-- Changes:            1.0, Created (PSP) 2021-06-01 HALO HALO 3.0
--                     2.0, 17-09-2021, PSP, JIRA HAL-84 (minor change in the cursor to accomodate new folder structure in HALO 4.0)
------------------------------------------------  
    l_binarydoc blob;
    l_error     clob;
    cursor l_files is
    select
        gom_s3_presigned_url(key, 1)    url,
        substr(key,
               instr(key, '/', -1) + 1) label,
        key
    from
        (
            select
                xt."Key" key
            from
                dual,
                xmltable ( xmlnamespaces ( default 'http://s3.amazonaws.com/doc/2006-03-01/' ),
                'ListBucketResult/Contents'
                        passing ( sys.xmltype.createxml(gom_s3_listobjects(p_source_folder)) )
                    columns
                        "Key" varchar2(4000) path 'Key'
                ) xt
        );

begin
    for s3_file in l_files loop
        dbms_lob.createtemporary(l_binarydoc, false);
        l_binarydoc := gom_download_url_object_blob(p_object_url => s3_file.url);
        if l_binarydoc is not null then
            gom_upload_s3_object_blob(
                p_blobfile => l_binarydoc,
                p_folder   => p_target_folder,
                p_filename => s3_file.label
            );

            if p_delete_source = 1 then
                gom_delete_s3_object(p_object_key => s3_file.key);
            end if;
            gom_write_log('INFO: GOM_COPY_S3_ATTACHMENTS - Copied '
                          || s3_file.label
                          || ' to ' || p_target_folder);
        end if;

    end loop;
exception
    when others then
        gom_write_log('ERROR: GOM_COPY_S3_ATTACHMENTS. Error copying working files from '
                      || p_source_folder
                      || ' to '
                      || p_target_folder
                      || '. ' || sqlerrm);
end;
/

