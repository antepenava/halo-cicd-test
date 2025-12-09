create or replace force editionable view interface_datamart.vw_meddra_hierarchy_delete_log (
    pk,
    meddra_hierarchy_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_hierarchy_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_hierarchy_delete_log src;


-- sqlcl_snapshot {"hash":"97d446ccee83aec24cf9868fd03838b13b586dbb","type":"VIEW","name":"VW_MEDDRA_HIERARCHY_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}