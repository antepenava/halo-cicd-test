-- liquibase formatted sql
-- changeset HALODB:1764329909279 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_wf_excess_tasks.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_wf_excess_tasks.sql:null:beda4534de2e092ff1080898f9e4042ff38e8a64:create

create or replace force editionable view halodb.vw_gom_wf_excess_tasks (
    wf_task_id,
    wf_id
) as
    select
        src.wf_task_id,
        src.wf_id
    from
        halodb.gom_wf_tasks src
    where
            src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
        and src.nullified_date is null
    minus
    select
        src2.wf_task_id,
        src2.wf_id
    from
        halodb.gom_wf_tasks src2
    where
            src2.entity_id = 1
        and src2.nullified_date is null;

