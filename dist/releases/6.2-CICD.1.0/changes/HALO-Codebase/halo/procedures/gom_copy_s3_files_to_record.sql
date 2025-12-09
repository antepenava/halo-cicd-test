-- liquibase formatted sql
-- changeset HALO:1764324917214 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_copy_s3_files_to_record.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_copy_s3_files_to_record.sql:null:d24c090928a9aedd372bf4d6e4448175d97e71df:create

create or replace procedure halo.gom_copy_s3_files_to_record (
    p_master_id         in number,
    p_target_master_id  in varchar2,
    p_attachmenturllist in varchar2 default null
) is 
------------------------------------------------ 
-- Purpose:            Copies S3 files from one master record to another
-- Input/Output:        
--        p_master_id: ID of the record for which to copy files 
--        p_target_master_id:  Folder of the child record where files should be copied to
--        p_attachmentUrlList: Colon separated list of Attachment URLs to copy from the master record - if not provided, all files are copied
-- Version:            1.0 
-- Changes:            1.0, Created (PSP) 2021-03-24
--                     1.1, PSP 01-02-2022, Updated to set attachment metadata 
--                     1.2, PSP 19-02-2022, Added p_attachmentUrlList
--                     1.3, PSP 19-02-2023, General update to make sure the function supports attachment copy also for existing target records https://insife.atlassian.net/browse/HLP-3196
--                     1.4, PSP, 2023-07-28 PSP, Updated to support on premise HLP-5835 
--                     1.5, GK, 26-06-2024, Adding the new column FILE_SIZE in the GOM_ATTACHMENT table (CUST-732)  
------------------------------------------------  
    l_binarydoc blob;
    l_error     clob;
    cursor l_files is
    select
        gom_s3_presigned_url(key, 1) url,
        substr(key,
               instr(key, '/', -1) + 1,
               length(key))          label
    from
        (
            select
                xt."Key" key
            from
                gom_process_master,
                xmltable ( xmlnamespaces ( default 'http://s3.amazonaws.com/doc/2006-03-01/' ),
                'ListBucketResult/Contents'
                        passing ( sys.xmltype.createxml(gom_s3_listobjects(gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER'
                        )
                                                                           || '/'
                                                                           || get_unique_key(p_master_id) || '/')) )
                    columns
                        "Key" varchar2(4000) path 'Key'
                ) xt
            where
                ( master_id = p_master_id )
                and nvl(master_deactivated, 0) = 0
                and current_revision = 1
                and ( p_attachmenturllist is null
                      or gom_check_multi_val_lov(
                    multivaluestring => p_attachmenturllist,
                    check_value      => xt."Key"
                ) = 1 )
        );

begin 
     
    -- Forward if on prem setup is being used. The on prem can also be called directly - this switch is added for backwards comp. 
    if gom_get_common_profile_value('Attachments', 'Attachment storage type') = 'On premise' then
        gom_copy_on_prem_files_to_record(p_master_id, p_target_master_id, p_attachmenturllist);
    else
        for s3_file in l_files loop
            dbms_lob.createtemporary(l_binarydoc, false);
            l_binarydoc := gom_download_url_object_blob(p_object_url => s3_file.url);
            if l_binarydoc is not null then
                gom_upload_s3_object_blob(
                    p_blobfile => l_binarydoc,
                    p_filename => s3_file.label,
                    p_folder   => gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                                || '/'
                                || get_unique_key(p_target_master_id)
                                || '/'
                );
            else
                l_error := 'Unable download the attachment from HALO';
            end if;

        end loop;
    
        -- Copy attachment metadata
        insert into gom_attachment (
            id,
            master_id,
            revision,
            object_store_ref_key,
            filename,
            title,
            description,
            author,
            comments,
            related_narrative,
            file_size
        )
            select
                gom_attachments_seq.nextval,
                p_target_master_id,
                gom_current_prec_revision(p_target_master_id),
                gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                || '/'
                || get_unique_key(p_target_master_id)
                || '/'
                || filename,
                filename,
                title,
                description,
                author,
                comments,
                related_narrative,
                file_size
            from
                gom_attachment
            where
                    master_id = p_master_id
                and revision = gom_current_prec_revision(p_master_id)
                and ( p_attachmenturllist is null
                      or gom_check_multi_val_lov(
                    multivaluestring => p_attachmenturllist,
                    check_value      => object_store_ref_key
                ) = 1 );

    end if;
exception
    when others then
        gom_write_log('ERROR: GOM_COPY_S3_FILES_TO_RECORD. Error copying working files for '
                      || p_master_id
                      || ' to '
                      || p_target_master_id
                      || '. ' || sqlerrm);
end;
/

