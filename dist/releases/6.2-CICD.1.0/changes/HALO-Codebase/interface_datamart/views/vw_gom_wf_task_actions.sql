-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329969785 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_wf_task_actions.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_wf_task_actions.sql:null:86c8fce5db78c57ae731e96d6f854ddac9914b6f:create

create or replace force editionable view interface_datamart.vw_gom_wf_task_actions (
    gom_wf_task_actions_id,
    wf_task_action_id,
    wf_task_id,
    wf_task_action_sortorder,
    wf_task_action_type,
    wf_task_action_repeat,
    block_distribution,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as gom_wf_task_actions_id,
        src.wf_task_action_id,
        src.wf_task_id,
        src.wf_task_action_sortorder,
        src.wf_task_action_type,
        src.wf_task_action_repeat,
        src.block_distribution,
        src.nullified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_wf_task_actions src;

