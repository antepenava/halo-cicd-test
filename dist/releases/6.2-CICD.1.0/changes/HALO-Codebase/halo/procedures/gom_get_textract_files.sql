-- liquibase formatted sql
-- changeset HALO:1764324934548 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_get_textract_files.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_get_textract_files.sql:null:dbfd77da9673a399c004c4b32c78d4e9790bbd26:create

create or replace procedure halo.gom_get_textract_files is 
------------------------------------------------ 
-- Purpose:            Download files for textract intake processing
-- Input/Output:       Configured via the Textract System configuration switches 
-- Changes:            1.0, 2021-03-24 Created (PSP)
------------------------------------------------  

    l_binarydoc       blob;
    l_infolder        varchar2(500) := gom_get_common_profile_value('Textract', 'INFOLDER');
    l_infolder_backup varchar2(500) := gom_get_common_profile_value('Textract', 'INFOLDER')
                                       || '/BACKUP';
    l_bucket          varchar2(500) := gom_get_common_profile_value('Textract', 'Bucket');
    l_wf_id           number := gom_get_common_profile_value('Textract', 'Workflow ID');
    l_organization_id number := gom_get_common_profile_value('Textract', 'Organization ID');
    l_process_id      number;
    l_master_id       number;
    l_no_of_reports   number;
    l_error           clob;
    l_url             varchar2(4000);
    cursor l_files is
    select
        key,
        get_filename(key) label
    from
        (
            select
                xt."Key" key
            from
                dual,
                xmltable ( xmlnamespaces ( default 'http://s3.amazonaws.com/doc/2006-03-01/' ),
                'ListBucketResult/Contents'
                        passing ( sys.xmltype.createxml(gom_s3_listobjects(l_infolder || '/', l_bucket)) )
                    columns
                        "Key" varchar2(4000) path 'Key'
                ) xt
            where 
                -- Only include PDF / Image files
                instr(
                    upper(xt."Key"),
                    '.JPG'
                ) > 0
                or instr(
                    upper(xt."Key"),
                    '.PNG'
                ) > 0
                or instr(
                    upper(xt."Key"),
                    '.PDF'
                ) > 0
                or instr(
                    upper(xt."Key"),
                    '.JPEG'
                ) > 0
        );

begin
    gom_set_session_tz();
    -- Get attachments  

    if l_infolder is null
       or l_wf_id is null then
        gom_write_log('ERROR: GOM_GET_TEXTRACT_FILES - No folder is configured for incoming files - or Workflow ID is missing.');
    elsif l_organization_id is null then
        gom_write_log('ERROR: GOM_GET_TEXTRACT_FILES - No organization ID configured.');
    elsif l_bucket is null then
        gom_write_log('ERROR: GOM_GET_TEXTRACT_FILES - No storage "Bucket" is configured for files.');
    else -- All good 

        select
            wf_coreprocess
        into l_process_id
        from
            gom_wf
        where
            wf_id = l_wf_id;

        for tfile in l_files loop
            dbms_lob.createtemporary(l_binarydoc, false);
            begin
                l_url := gom_s3_presigned_url(
                    p_object       => tfile.key,
                    p_strip_quotes => 1,
                    p_type         => 'GET',
                    p_bucket       => l_bucket
                );

                l_binarydoc := gom_download_url_object_blob(p_object_url => l_url);
                insert into gom_blobs (
                    attachment,
                    filename
                ) values ( l_binarydoc,
                           tfile.label );

            exception
                when others then
                    gom_write_log('ERROR: GOM_GET_TEXTRACT_FILES - Error downloading file from submission record'
                                  || tfile.key
                                  || ' to '
                                  || l_infolder
                                  || ', ' || sqlerrm);
            end;

            if l_binarydoc is not null then
                begin 
                
                  -- Add record
                    gom_create_new_record(
                        p_wf_coreprocess => l_process_id,
                        p_orgentity_id   => l_organization_id,
                        p_title          => tfile.label,
                        p_wf_id          => l_wf_id,
                        p_new_record     => l_master_id,
                        p_schedule       => 1
                    );
               
                  -- upload to s3 - l_submission_id
                    gom_upload_s3_object_blob(
                        p_blobfile => l_binarydoc,
                        p_filename => tfile.label,
                        p_folder   => gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                                    || '/'
                                    || get_unique_key(l_master_id, 1)
                                    || '/'
                    );

                exception
                    when others then
                   -- Failed
                        gom_write_log('ERROR: GOM_GET_TEXTRACT_FILES - Failed to process the file ' || tfile.label);
                        exit;
                end;
                
                
                -- Finalize and cleanup / backup

                begin
                        --   UPLOAD l_binarydoc to backupfolder
                    gom_upload_s3_object_blob(
                        p_blobfile   => l_binarydoc,
                        p_filename   => to_char(current_date, 'YYYYMMDD_HH24MISS')
                                      || '_'
                                      || tfile.label,
                        p_folder     => l_infolder_backup || '/',
                        p_bucketname => l_bucket
                    );

                    gom_delete_s3_object(
                        p_object_key => tfile.key,
                        p_bucket     => l_bucket
                    );
                exception
                    when others then
                        gom_write_log('ERROR: GOM_GET_TEXTRACT_FILES - Error moving file from infolder to BACKUP '
                                      || tfile.key || sqlerrm);
                end;

            end if;

            l_no_of_reports := l_no_of_reports + 1;
        end loop;

    end if;

    gom_write_log('INFO: GOM_GET_TEXTRACT_FILES - Processed '
                  || l_no_of_reports
                  || ' file from '
                  || l_bucket
                  || '/' || l_infolder);

exception
    when others then
        gom_write_log('ERROR: GOM_GET_TEXTRACT_FILES - Error processing incoming E2B file / ACK ' || sqlerrm);
end;
/

