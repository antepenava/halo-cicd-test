create or replace force editionable view halodb.vw_gom_wf_tasks_delete_log (
    pk,
    gom_wf_tasks_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_wf_tasks_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_wf_tasks_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"a690db5b7a592abeb50ff23038e1cb8955ab9b47","type":"VIEW","name":"VW_GOM_WF_TASKS_DELETE_LOG","schemaName":"HALODB","sxml":""}