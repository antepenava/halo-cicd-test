-- liquibase formatted sql
-- changeset HALO:1764246464227 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_copy_s3_files_to_child.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_copy_s3_files_to_child.sql:null:fe2d17db5bd69a6fc9414ba045e57c65fc94060c:create

create or replace procedure halo.gom_copy_s3_files_to_child (
    p_master_id    in number,
    p_child_folder in varchar2,
    p_child_id     in number
) is 
------------------------------------------------ 
-- Purpose:            Copies S3 files from root of current record into the root of the selected child record
-- Input/Output:        
--        p_master_id: ID of the record for which to copy files 
--        p_child_folder:  Folder of the child record where files should be copied to
-- Version:            1.0 
-- Changes:            1.0, Created (PSP) 2020-11-15 New
--                     2.0, 2021-08-29, PSP, Updated to use GOM_ADD_ATTACHMENT - JIRA HL-37
------------------------------------------------  
    l_binarydoc blob;
    l_id        number;
    l_error     clob;
    cursor l_files is
    select
        gom_s3_presigned_url(key, 1) url,
        substr(key,
               instr(key, '/', 1, 4) + 1,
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
        );

begin
    for s3_file in l_files loop
        dbms_lob.createtemporary(l_binarydoc, false);
        l_binarydoc := gom_download_url_object_blob(p_object_url => s3_file.url);
        if l_binarydoc is not null then
            gom_add_attachment(
                p_master_id            => p_child_id,
                p_revision             => gom_current_prec_revision(p_child_id),
                p_object_store_ref_key => p_child_folder || s3_file.label,
                p_filename             => s3_file.label,
                p_title                => s3_file.label,
                p_description          => '',
                p_author               => '',
                p_comments             => '',
                p_related_narrative    => '',
                p_blob                 => l_binarydoc,
                p_id                   => l_id
            );
        else
            l_error := 'Unable download the attachment from HALO';
        end if;

    end loop;
exception
    when others then
        gom_write_log('ERROR: GOM_COPY_S3_FILES_TO_CHILD. Error copying working files for '
                      || p_master_id
                      || ' to child folder '
                      || p_child_folder
                      || '. ' || sqlerrm);
end;
/

