-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329967569 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_schedule_instances.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_schedule_instances.sql:null:991e5e9feb0863d6ea186c2a707d8e8ac5ddb012:create

create or replace force editionable view interface_datamart.vw_gom_schedule_instances (
    gom_schedule_instances_id,
    schedule_instance_wf_id,
    schedule_instance_task_inst_id,
    schedule_id,
    schedule_instance_process_id,
    schedule_parent_id,
    schedule_instance_wf_task_id,
    schedule_instance_date,
    schedule_instance_actual_date,
    schedule_instance_territory,
    schedule_instance_product,
    schedule_instance_study,
    schedule_instance_orgentity,
    schedule_process_record_fixed,
    record_content_end_date,
    record_content_start_date,
    source_rowid
) as
    select
        src.schedule_instance_id as gom_schedule_instances_id,
        src.schedule_instance_wf_id,
        src.schedule_instance_task_inst_id,
        src.schedule_id,
        src.schedule_instance_process_id,
        src.schedule_parent_id,
        src.schedule_instance_wf_task_id,
        src.schedule_instance_date,
        src.schedule_instance_actual_date,
        src.schedule_instance_territory,
        src.schedule_instance_product,
        src.schedule_instance_study,
        src.schedule_instance_orgentity,
        src.schedule_process_record_fixed,
        src.record_content_end_date,
        src.record_content_start_date,
        src.rowid                as source_rowid
    from
        halodb.vw_gom_schedule_instances src;

