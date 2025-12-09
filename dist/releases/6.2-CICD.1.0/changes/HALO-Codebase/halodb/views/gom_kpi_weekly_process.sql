-- liquibase formatted sql
-- changeset HALODB:1764329883610 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\gom_kpi_weekly_process.sql
-- sqlcl_snapshot src/database/halodb/views/gom_kpi_weekly_process.sql:null:6326abf153cae0ec5fda7f85a2fafaf36d4646a0:create

create or replace force editionable view halodb.gom_kpi_weekly_process (
    entity_id,
    label,
    serie,
    record_count,
    territory_id,
    wf_id,
    process_id,
    wf_name,
    study_id,
    product_id,
    orgentity_id,
    region_id
) as
    select
        entity_id,
        label,
        serie,
        count(instance_id) record_count,
        territory_id,
        wf_id,
        process_id,
        wf_name,
        study_id,
        product_id,
        orgentity_id,
        region_id
    from
        (
            select
                entity_id,
                to_char(completed_time, 'YYYY-WW') label,
                'Completed as expected'            serie,
                instance_id,
                territory_id,
                wf_id,
                process_id,
                wf_name,
                study_id,
                product_id,
                orgentity_id,
                region_id
            from
                gom_task_completion_kpi_data
            where
                    completed_late = 0
                and routed_back = 0
                and completed = 1
            union all
            select
                entity_id,
                to_char(completed_time, 'YYYY-WW') label,
                'Completed late'                   serie,
                instance_id,
                territory_id,
                wf_id,
                process_id,
                wf_name,
                study_id,
                product_id,
                orgentity_id,
                region_id
            from
                gom_task_completion_kpi_data
            where
                    completed_late = 1
                and completed = 1
            union all
            select
                entity_id,
                to_char(completed_time, 'YYYY-WW') label,
                'Completed after route back'       serie,
                instance_id,
                territory_id,
                wf_id,
                process_id,
                wf_name,
                study_id,
                product_id,
                orgentity_id,
                region_id
            from
                gom_task_completion_kpi_data
            where
                    routed_back = 1
                and completed = 1
        )
    group by
        entity_id,
        label,
        serie,
        territory_id,
        wf_id,
        process_id,
        wf_name,
        study_id,
        product_id,
        orgentity_id,
        region_id;

