-- liquibase formatted sql
-- changeset HALO:1764246463803 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_copy_on_prem_files_to_record.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_copy_on_prem_files_to_record.sql:null:44cbf700d39640c490d16aa7b613132b5fa599fb:create

create or replace procedure halo.gom_copy_on_prem_files_to_record (
    p_master_id         in number,
    p_target_master_id  in varchar2,
    p_attachmenturllist in varchar2 default null
) is 
------------------------------------------------ 
-- Purpose:            Copies On premise files from one master record to another
-- Input/Output:        
--        p_master_id: ID of the record for which to copy files 
--        p_target_master_id:  Folder of the child record where files should be copied to
--        p_attachmentUrlList: Colon separated list of Attachment URLs to copy from the master record - if not provided, all files are copied
-- Changes:            1.0, Created (PSP) 2023-07-28 HLP-5835
--                     2.0, Added p_comments, HLP-6980 
------------------------------------------------  
    l_binarydoc    blob;
    l_attachmentid number;
    l_error        clob;
    cursor l_files is
    select
        object_store_ref_key,
        filename,
        title,
        description,
        author,
        comments
    from
             gom_attachment a
        join gom_process_master m on m.master_id = a.master_id
                                     and m.revision = a.revision
    where
        ( m.master_id = p_master_id )
        and nvl(m.master_deactivated, 0) = 0
        and m.current_revision = 1
        and ( p_attachmenturllist is null
              or gom_check_multi_val_lov(
            multivaluestring => p_attachmenturllist,
            check_value      => a.object_store_ref_key
        ) = 1 );

begin
    for onprem_file in l_files loop
        dbms_lob.createtemporary(l_binarydoc, false);
        l_binarydoc := gom_download_url_object_blob(p_object_url => gom_get_common_profile_value('On premise attachments', 'Base URL'
        )
                                                                    || '/'
                                                                    || onprem_file.object_store_ref_key);

        if l_binarydoc is not null then
            gom_add_attachment(
                p_master_id            => p_target_master_id,
                p_revision             => gom_current_prec_revision(p_target_master_id),
                p_object_store_ref_key => null, -- Defaults to standard storage path if not provided
                p_filename             => onprem_file.filename,
                p_title                => onprem_file.title,
                p_description          => onprem_file.description,
                p_author               => onprem_file.author,
                p_blob                 => l_binarydoc,
                p_id                   => l_attachmentid,
                p_comments             => onprem_file.comments
            );
        else
            l_error := 'Unable download the attachment from HALO';
        end if;

    end loop;
exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_COPY_ON_PREM_FILES_TO_RECORD', 4,
                                 'ERROR: GOM_COPY_ON_PREM_FILES_TO_RECORD. Error copying working files for '
                                 || p_master_id
                                 || ' to '
                                 || p_target_master_id
                                 || '. '
                                 || sqlerrm);
end;
/

