-- liquibase formatted sql
-- changeset HALODB:1764329909602 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_wf_task_actions_load.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_wf_task_actions_load.sql:null:599cb4df29f102eb5a97fa816a283a0c14f2aa99:create

create or replace force editionable view halodb.vw_gom_wf_task_actions_load (
    id,
    wf_task_action_id,
    wf_task_id,
    wf_task_action_sortorder,
    wf_task_action_type,
    wf_task_action_repeat,
    last_modified_date,
    entity_id,
    nullified_date,
    block_distribution,
    wf_id
) as
    select
        id,
        wf_task_action_id,
        wf_task_id,
        wf_task_action_sortorder,
        wf_task_action_type,
        wf_task_action_repeat,
        last_modified_date,
        entity_id,
        nullified_date,
        block_distribution,
        wf_id
    from
        halodb.gom_wf_task_actions_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

