-- liquibase formatted sql
-- changeset HALODB:1764329906793 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_schedule_instances.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_schedule_instances.sql:null:71fc446a7719f383a60ce64e4f21dcf3af49d770:create

create or replace force editionable view halodb.vw_gom_schedule_instances (
    schedule_instance_id,
    schedule_instance_date,
    schedule_instance_wf_id,
    schedule_instance_task_inst_id,
    schedule_instance_actual_date,
    schedule_id,
    schedule_instance_process_id,
    schedule_instance_territory,
    schedule_instance_product,
    schedule_instance_study,
    schedule_instance_orgentity,
    schedule_parent_id,
    schedule_process_record_fixed,
    schedule_instance_wf_task_id,
    record_content_end_date,
    record_content_start_date,
    entity_id
) as
    select
        src.schedule_instance_id,
        src.schedule_instance_date,
        src.schedule_instance_wf_id,
        src.schedule_instance_task_inst_id,
        src.schedule_instance_actual_date,
        src.schedule_id,
        src.schedule_instance_process_id,
        src.schedule_instance_territory,
        src.schedule_instance_product,
        src.schedule_instance_study,
        src.schedule_instance_orgentity,
        src.schedule_parent_id,
        src.schedule_process_record_fixed,
        src.schedule_instance_wf_task_id,
        src.record_content_end_date,
        src.record_content_start_date,
        src.entity_id
    from
        halodb.gom_schedule_instances src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

