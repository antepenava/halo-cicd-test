-- liquibase formatted sql
-- changeset HALODB:1764329909464 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_wf_task_actions.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_wf_task_actions.sql:null:860699a9d9e358f5ce55c7d8990a73be5d895f99:create

create or replace force editionable view halodb.vw_gom_wf_task_actions (
    id,
    wf_task_action_id,
    wf_task_id,
    wf_id,
    wf_task_action_sortorder,
    wf_task_action_type,
    wf_task_action_repeat,
    block_distribution,
    last_modified_date,
    nullified_date,
    entity_id
) as
    select
        src.id,
        src.wf_task_action_id,
        src.wf_task_id,
        src.wf_id,
        src.wf_task_action_sortorder,
        src.wf_task_action_type,
        src.wf_task_action_repeat,
        src.block_distribution,
        src.last_modified_date,
        src.nullified_date,
        src.entity_id
    from
        halodb.gom_wf_task_actions src
    where
            src.entity_id = (
                select
                    max(wf.entity_id)
                from
                         halodb.gom_wf wf
                    join halodb.gom_wf_tasks t on wf.wf_id = t.wf_id
                where
                        t.wf_task_id = src.wf_task_id
                    and wf.entity_id in ( 1, sys_context('halo_ctx', 'HALO_ENTITY_ID') )
                    and wf.nullified_date is null
            )
        and nullified_date is null;

