create or replace force editionable view interface_datamart.vw_gom_wf_delete_log (
    pk,
    gom_wf_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_wf_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_wf_delete_log src;


-- sqlcl_snapshot {"hash":"c1bef4d366b5e50d2dd9748655ffb8984d81e751","type":"VIEW","name":"VW_GOM_WF_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}