-- liquibase formatted sql
-- changeset HALO:1764246562278 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\sdb_transfer_attachments.sql
-- sqlcl_snapshot src/database/halo/procedures/sdb_transfer_attachments.sql:null:bde70b27c6e17f7c04d13f8640bbc964069062ae:create

create or replace procedure halo.sdb_transfer_attachments is
   ------------------------------------------------
   -- Purpose:            This procedure transfers attachments (binary files) from the SDB integration
   -- Input/Output:       N/A - The procedure must be triggered by an external method (e.g. a database job)
   -- Version:            1.0, 2018-02-03
   -- Changes:            1.0, Created (PSP)
   -- Changes:            2.0, Added handling of multiple submission records (i.e. for investigators) HALO 2.2
   --                     2.1, Removed AWS_URL_ENCODE as this is obsolete (PSP) 16-01-2022
   ------------------------------------------------
    cursor attachments is
    select distinct
        gb.id          id,
        gb.filename    filename,
        gb.report_id   report_id,
        vs."Unique ID" process_record_id
    from
             gom_blobs gb
        join sdb_submission_data sdb
        left join view_submissions    vs on vs."Safety database report ID" = sdb.regreportid -- Get submission records (for investigators there could be multiple HALO submissions linked to the same SDB submisison record)
         on sdb.regreportid = gb.report_id
                                                                                             and sdb.processed is not null
    where
        gb.processed is null
        and sdb.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

    attachment_blob blob;
    v_attachment_id number;
begin
    gom_set_session_tz();
    for attachment in attachments loop
        if attachment.process_record_id is null then
            gom_write_log('INFO: Attachment '
                          || attachment.filename || ' continuing as master_id is null ');
            continue;
        else
            gom_write_log('INFO: Attachment '
                          || attachment.filename
                          || ' beginning processing '
                          || attachment.process_record_id || ')');

            begin
                select
                    attachment
                into attachment_blob
                from
                    gom_blobs
                where
                    id = attachment.id;

                gom_add_attachment(
                    p_master_id            => attachment.process_record_id,
                    p_revision             => gom_current_prec_revision(attachment.process_record_id),
                    p_object_store_ref_key => null,
                    p_filename             => regexp_replace(attachment.filename, ':', '-'),
                    p_title                => regexp_replace(attachment.filename, ':', '-'),
                    p_description          => '',
                    p_author               => '',
                    p_comments             => '',
                    p_related_narrative    => '',
                    p_blob                 => attachment_blob,
                    p_id                   => v_attachment_id
                );

                gom_upload_s3_object(attachment.id,
                                     (gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                                      || '/'
                                      || get_unique_key(attachment.process_record_id, null) || '/'));

            -- Mark attachment record as processed
                update gom_blobs
                set
                    processed = 1,
                    processed_date = current_timestamp
                where
                    id = attachment.id;

                gom_write_log('INFO: Attachment '
                              || attachment.filename
                              || ' uploaded to S3 (Process record '
                              || attachment.process_record_id || ')');

            end;

        end if;
    end loop;

end;
/

