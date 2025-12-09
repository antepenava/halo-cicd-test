-- liquibase formatted sql
-- changeset HALODB:1764329906642 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_schedule.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_schedule.sql:null:4384ec9766e4af0e12f061bda777ed3652e6b29c:create

create or replace force editionable view halodb.vw_gom_schedule (
    schedule_id,
    schedule_start_date,
    schedule_end_date,
    schedule_repeat,
    schedule_daily,
    schedule_monthly,
    schedule_core_process,
    schedule_wf_id,
    schedule_territory,
    gom_schedule_user,
    gom_schedule_updated,
    gom_schedule_created,
    schedule_yearly,
    schedule_product,
    schedule_study,
    schedule_orgentity,
    schedule_monthly_select,
    schedule_new_records,
    schedule_name,
    schedule_parent_id,
    schedule_periodicity,
    schedule_final_days,
    schedule_process_record_id,
    schedule_child_records,
    schedule_wf_task_id,
    last_modified_date,
    record_content_clear,
    record_update_period,
    entity_id
) as
    select
        schedule_id,
        schedule_start_date,
        schedule_end_date,
        schedule_repeat,
        schedule_daily,
        schedule_monthly,
        schedule_core_process,
        schedule_wf_id,
        schedule_territory,
        gom_schedule_user,
        gom_schedule_updated,
        gom_schedule_created,
        schedule_yearly,
        schedule_product,
        schedule_study,
        schedule_orgentity,
        schedule_monthly_select,
        schedule_new_records,
        schedule_name,
        schedule_parent_id,
        schedule_periodicity,
        schedule_final_days,
        schedule_process_record_id,
        schedule_child_records,
        schedule_wf_task_id,
        last_modified_date,
        record_content_clear,
        record_update_period,
        src.entity_id
    from
        halodb.gom_schedule src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

