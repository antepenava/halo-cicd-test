-- liquibase formatted sql
-- changeset HALO:1764246463898 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_copy_previous_attachments_to_current.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_copy_previous_attachments_to_current.sql:null:524192a19206029249d4208f7ee9e6c0a938c59b:create

create or replace procedure halo.gom_copy_previous_attachments_to_current (
    p_master_id            in number,
    p_delete_source_folder in number default 0,
    p_attachmenturllist    in varchar2 default null
) is
------------------------------------------------
-- Purpose:            Copies latest available attachments from the record revisions into the current record revision
-- Input/Output:       p_master_id: Record ID
--                     p_delete_source_folder: 1 to delete source files
-- Changes:            1.0, 17-09-2021, PSP, JIRA HAL-84
--                     2.0, 25-01-2022 PSP, Minor update to update notes field with remark
--                     2.1, 10-02-2022 PSP, Updated to copy only from the latest, previous revision 
--                     3.0, 12-08-2022 PSP, Updated to populate GOM_ATTACHMENT metadata (https://insife.atlassian.net/browse/HLP-1990)  
--                     4.0, 14-10-2022 JD, Reintroduce update statement for gom_process_master.master_notes (https://insife.atlassian.net/browse/HLP-2494)  
--                     5.0, 26-06-2024 GK, Adding the new column FILE_SIZE in the GOM_ATTACHMENT table (CUST-732)  
------------------------------------------------

    l_binarydoc        blob;
    l_error            clob;
    l_previousrevision number;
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
                                                                           || get_unique_key(p_master_id, revision) || '/')) )
                    columns
                        "Key" varchar2(4000) path 'Key'
                ) xt
            where
                ( master_id = p_master_id )
                and nvl(master_deactivated, 0) = 0
                and ( revision = (
                    select
                        max(revision)
                    from
                        gom_attachment
                    where
                            master_id = p_master_id
                        and revision != gom_current_prec_revision(p_master_id)
                ) )  -- Get the latest revision where attachments are actually present
                and ( p_attachmenturllist is null
                      or gom_check_multi_val_lov(
                    multivaluestring => p_attachmenturllist,
                    check_value      => xt."Key"
                ) = 1 )
        );

begin
    begin
        select
            max(revision)
        into l_previousrevision
        from
            gom_attachment
        where
                master_id = p_master_id
            and revision != gom_current_prec_revision(p_master_id);

    exception
        when others then
            l_previousrevision := null;
    end;

    for s3_file in l_files loop
        dbms_lob.createtemporary(l_binarydoc, false);
        l_binarydoc := gom_download_url_object_blob(p_object_url => s3_file.url);
        gom_upload_s3_object_blob(
            p_blobfile => l_binarydoc,
            p_filename => s3_file.label,
            p_folder   => gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                        || '/'
                        || get_unique_key(p_master_id)
                        || '/'
        );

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
            and revision = l_previousrevision
            and ( p_attachmenturllist is null
                  or gom_check_multi_val_lov(
                multivaluestring => p_attachmenturllist,
                check_value      => object_store_ref_key
            ) = 1 );

    update gom_process_master
    set
        master_notes = nvl2(master_notes, '. ', '')
                       || to_char(current_date, 'DD-MON-YYYY')
                       || ' Attachments automatically copied from previous version.'
    where
            master_id = p_master_id
        and current_revision = 1;

exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_COPY_PREVIOUS_ATTACHMENTS_TO_CURRENT', 4,
                                 'ERROR: GOM_COPY_PREVIOUS_ATTACHMENTS_TO_CURRENT. Error copying previous attachments for Master ID '
                                 || p_master_id
                                 || ' to latest revision. '
                                 || sqlerrm);
end;
/

