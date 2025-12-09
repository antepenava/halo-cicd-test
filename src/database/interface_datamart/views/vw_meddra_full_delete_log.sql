create or replace force editionable view interface_datamart.vw_meddra_full_delete_log (
    pk,
    meddra_full_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_full_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_full_delete_log src;


-- sqlcl_snapshot {"hash":"c27c1e31d4cb7b220a4febbad3fda32269926b38","type":"VIEW","name":"VW_MEDDRA_FULL_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}