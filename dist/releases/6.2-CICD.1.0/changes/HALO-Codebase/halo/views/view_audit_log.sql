-- liquibase formatted sql
-- changeset HALO:1764329026865 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_audit_log.sql
-- sqlcl_snapshot src/database/halo/views/view_audit_log.sql:null:6fb8b63e7770af458a29a3dee2dadcc349068d6d:create

create or replace force editionable view halo.view_audit_log (
    field_label,
    new_value,
    previous_value,
    record_version,
    update_time,
    update_user,
    process_record_id,
    gom_audit_blob_id,
    blob_size,
    master_title,
    current_master_id
) as
    with master_id as (
        select /*+ materialize */
            nvl(
                v('P44_PROCESS_RECORD_ID'),
                v('P44_NON_PROCESS_RECORD_ID')
            ) val
        from
            dual
    ), multi_master_ids as (
        select /*+ materialize */
            regexp_substr(
                v('P44_MULTI_PROCESS_RECORD_IDS'),
                '[^-]+',
                1,
                level
            ) val
        from
            dual
        connect by
            regexp_substr(
                v('P44_MULTI_PROCESS_RECORD_IDS'),
                '[^-]+',
                1,
                level
            ) is not null
    )
    select
        field_label,
        new_value,
        previous_value,
        record_version,
        update_time,
        update_user,
        process_record_id,
        gom_audit_blob_id,
        blob_size,
        master_title,
        current_master_id
    from
             view_audit_log_full
        join master_id on 1 = 1
        join multi_master_ids on 1 = 1
    where
        ( process_record_id = master_id.val 
-- Audit log can also be called using a commaseparated list of process ID  
          or process_record_id in (
            select
                val
            from
                multi_master_ids
        ) );

