-- liquibase formatted sql
-- changeset HALO:1764246464684 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_copy_working_files.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_copy_working_files.sql:null:a9140df769525caa9db75114902b5052c4154e59:create

create or replace procedure halo.gom_copy_working_files (
    p_master_id in number,
    p_revision  in number
) is 
------------------------------------------------ 
-- Purpose:            Copies S3 files from root into the temporary working file repository 
-- Input/Output:        
--        p_master_id: ID of the record for which to copy files 
--        p_revision:  Revision of the TARGET record (the procedure copies files from the previous revision) 
-- Version:            1.0 
-- Changes:            1.0, Created (PSP) 2020-08-14 HALO 2.3 
--                     2.0, PSP, Updated to refresh azure token. JIRA HALO-72
--                     3.0, JD, updated cursor sql to extract file name after 3rd occurrence of '/'
------------------------------------------------  
    l_prev_revision number := p_revision - 1;
    l_binarydoc     blob;
    l_folder        varchar2(500) := get_unique_key_onedrive(p_master_id);
    l_error         clob;
    cursor l_files is
    select
        gom_s3_presigned_url(key, 1) url,
        substr(key,
               instr(key, '/', 1, 3) + 1,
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
                                                                           || get_unique_key(p_master_id, l_prev_revision) || '/')) )
                    columns
                        "Key" varchar2(4000) path 'Key'
                ) xt
            where
                ( master_id = p_master_id )
                and nvl(master_deactivated, 0) = 0
                and instr(
                    upper(xt."Key"),
                    '.PDF'
                ) = 0 -- Exclude PDF files 
                and current_revision = 1
        );

begin
    gom_azure_login(
        p_client        => gom_decrypt(gom_get_common_profile_value('Onedrive Integration', 'Client ID')),
        p_secret        => gom_decrypt(gom_get_common_profile_value('Onedrive Integration', 'Secret')),
        p_user_login_id => v('APP_USER')
    );

    l_error := gom_create_onedrive_folder(l_folder); -- Create working folder for new record revision 
    for s3_file in l_files loop
        dbms_lob.createtemporary(l_binarydoc, false);
        l_binarydoc := gom_download_url_object_blob(p_object_url => s3_file.url);
        if l_binarydoc is not null then
            gom_upload_onedrive_object_blob(
                p_blob     => l_binarydoc,
                p_folder   => l_folder,
                p_filename => s3_file.label,
                p_err      => l_error
            );
        else
            l_error := 'Unable download the attachment from HALO';
        end if;

    end loop;

exception
    when others then
        gom_write_log('ERROR: GOM_COPY_WORKING_FILES. Error copying working files for '
                      || p_master_id
                      || ' revision '
                      || p_revision
                      || '. ' || sqlerrm);
end;
/

