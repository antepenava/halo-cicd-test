-- liquibase formatted sql
-- changeset HALO:1764246464375 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_copy_s3_files_to_edit_online.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_copy_s3_files_to_edit_online.sql:null:cdf8c7bff887f0fe7f3659a0f8cbf196ed798fa2:create

create or replace procedure halo.gom_copy_s3_files_to_edit_online (
    p_master_id    in number,
    p_filename     in varchar2,
    p_id           in number,
    p_user         in varchar2,
    p_out_filename out varchar2
) is 
------------------------------------------------ 
-- Purpose:            Copies S3 files from one master record to another
-- Input/Output:        
--        p_master_id: ID of the record for which to copy files 
-- Version:            1.0 
-- Changes:            1.0, Created (AJ) 2024-03-27
--                     1.1, 26-06-2024 GK, Adding the new column FILE_SIZE in the GOM_ATTACHMENT table (CUST-732)  
--                     2.0, 02-12-2024 SB, Fixed ELSE part of statement when the file is annotated to correctly name first version
--					   3.0, 03-12-2024 GK, HLP-11238, redesigned versioning inside filenames
--------------------------------------------  
    l_binarydoc         blob;
    l_filename          varchar2(255);
    l_filename_extn     varchar2(20);
    l_filename_new      varchar2(255);
    l_edit_count        number;
    l_filename_annotate varchar2(255);
    l_version           number;
    l_filename_exists   number;
    l_error             clob;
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
        )
    where
        substr(key,
               instr(key, '/', -1) + 1,
               length(key)) = p_filename;

begin
    select
        substr(p_filename,
               0,
               instr(p_filename, '.') - 1) filename,
        substr(p_filename,
               instr(p_filename, '.'),
               length(p_filename))         fileextn
    into
        l_filename,
        l_filename_extn
    from
        dual;
		--l_filename_new := l_filename||'_ANNOTAE_V1'||l_filename_extn;
    gom_write_log('INFO: GOM_COPY_S3_FILES_TO_EDIT_ONLINE:    MASTER_ID '
                  || p_master_id
                  || ' l_filename_extn '
                  || l_filename_extn
                  || ' l_filename ' || l_filename);

    if instr(p_filename, '_ANNOTATE (') = 0 then
        l_filename_new := l_filename
                          || '_ANNOTATE (1)'
                          || l_filename_extn;
        gom_write_log('INFO: GOM_COPY_S3_FILES_TO_EDIT_ONLINE:    MASTER_ID '
                      || p_master_id
                      || ' l_filename_new ' || l_filename_new);
    else
        l_filename_annotate := p_filename;
        l_version := to_number ( substr(l_filename_annotate,
                                        instr(l_filename_annotate, '_ANNOTATE (') + length('_ANNOTATE ('),
                                        instr(l_filename_annotate, l_filename_extn, 1) -(instr(l_filename_annotate, '_ANNOTATE (') + length
                                        ('_ANNOTATE (')) - 1) ) + 1;

        l_filename_new := substr(l_filename_annotate,
                                 1,
                                 instr(l_filename_annotate, '_ANNOTATE (') + length('_ANNOTATE (') - 2)
                          || '('
                          || to_char(l_version)
                          || ')'
                          || l_filename_extn;

        gom_write_log('INFO: GOM_COPY_S3_FILES_TO_EDIT_ONLINE:    MASTER_ID '
                      || p_master_id
                      || ' l_version  '
                      || l_version
                      || ' l_filename_new ' || l_filename_new);

    end if;

    loop
        select
            max(1)
        into l_filename_exists
        from
            gom_attachment
        where
                master_id = p_master_id
            and revision = gom_current_prec_revision(p_master_id)
            and filename = l_filename_new;

        if l_filename_exists = 1 then
            l_version := nvl(l_version, 1) + 1;
            l_filename_new := substr(l_filename_new,
                                     1,
                                     instr(l_filename_new, '_ANNOTATE (') + length('_ANNOTATE (') - 2)
                              || '('
                              || to_char(l_version)
                              || ')'
                              || l_filename_extn;

            gom_write_log('INFO: GOM_COPY_S3_FILES_TO_EDIT_ONLINE:    MASTER_ID '
                          || p_master_id
                          || ' New l_version  '
                          || l_version
                          || ' New l_filename_new ' || l_filename_new);

        else
            exit;
        end if;

    end loop;

    for s3_file in l_files loop
        dbms_lob.createtemporary(l_binarydoc, false);
        l_binarydoc := gom_download_url_object_blob(p_object_url => s3_file.url);
        if l_binarydoc is not null then 

				--l_file_name := s3_file.label||'_ANNOTAE_V1';
            gom_upload_s3_object_blob(
                p_blobfile => l_binarydoc,
                p_filename => l_filename_new,
                p_folder   => gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                            || '/'
                            || get_unique_key(p_master_id)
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
            p_master_id,
            gom_current_prec_revision(p_master_id),
            gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
            || '/'
            || get_unique_key(p_master_id)
            || '/'
            || l_filename_new,
            l_filename_new,
            l_filename_new,
            description,
            p_user,
            comments,
            related_narrative,
            file_size
        from
            gom_attachment
        where
                master_id = p_master_id
            and revision = gom_current_prec_revision(p_master_id)
            and id = p_id;

    p_out_filename := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                      || '/'
                      || get_unique_key(p_master_id)
                      || '/'
                      || l_filename_new;

exception
    when others then
        gom_write_log('ERROR: GOM_COPY_S3_FILES_TO_EDIT_ONLINE. Error copying working files for '
                      || p_master_id
                      || ' to '
                      || p_master_id
                      || '. ' || dbms_utility.format_error_backtrace());
end;
/

