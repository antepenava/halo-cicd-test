create or replace force editionable view interface_datamart.vw_gom_wf_task_actions_delete_log (
    pk,
    gom_wf_task_actions_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_wf_task_actions_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_wf_task_actions_delete_log src;


-- sqlcl_snapshot {"hash":"48740464ed65f3ac069d24c0517043198df228f2","type":"VIEW","name":"VW_GOM_WF_TASK_ACTIONS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}