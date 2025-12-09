-- liquibase formatted sql
-- changeset HALO:1764329026996 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_audit_log_full.sql
-- sqlcl_snapshot src/database/halo/views/view_audit_log_full.sql:null:15cadf711bd17ae142c5944cfa78c6f9da71ef91:create

create or replace force editionable view halo.view_audit_log_full (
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
    current_master_id,
    wf_name
) as
    with master_id as (
        select /*+ materialize */
            v('P44_PROCESS_RECORD_ID') val
        from
            dual
    ), time_from as (
        select /*+ materialize */
            v('P12_FROM') val
        from
            dual
    ), time_to as (
        select /*+ materialize */
            v('P12_TO') val
        from
            dual
    )
    select
        main.field_label,
        main.field_value     new_value,
        main.audit_value_old prev_value,
        main.record_version,
        main.update_time,
        main.update_user,
        main.process_record_id,
        null                 gom_audit_blob_id,
        null                 blob_size,
        decode(gm.master_title, null, null, gm.master_title || ' - ')
        || decode(main.process_record_id, -1, 'Users', -99999, 'User-Role mapping',
                  -88888, 'List value metadata', -77777, 'List values', -66666,
                  'User Groups', -55555, 'Workflows', -44444, 'Workflow Task actions',
                  -22222, 'Scheduler records', -33333, main.process_record_id),
        gm.master_id         current_master_id,
        gom_wf.wf_name
    from
             (
            select
                field_label,
                field_value,
                record_version,
                update_time,
                update_user,
                process_record_id,
                audit_value_old
            from
                gom_audit_chars
        ) main
        join master_id on 1 = 1
        join time_from on 1 = 1
        join time_to on 1 = 1
        left join gom_process_master gm on gm.current_revision = 1
                                           and gm.master_id = main.process_record_id
        left join gom_wf on gom_wf.wf_id = gm.master_wf_id
    where
        ( process_record_id = nvl(master_id.val, process_record_id) )
        and ( update_time >= nvl(time_from.val, update_time) )
        and ( trunc(update_time) <= nvl(time_to.val,
                                        trunc(update_time)) );

