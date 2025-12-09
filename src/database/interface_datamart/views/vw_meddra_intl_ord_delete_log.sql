create or replace force editionable view interface_datamart.vw_meddra_intl_ord_delete_log (
    pk,
    meddra_intl_ord_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_intl_ord_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_intl_ord_delete_log src;


-- sqlcl_snapshot {"hash":"3e69e42c5edd61b39ade72b3d0cc8b6bb242d2ca","type":"VIEW","name":"VW_MEDDRA_INTL_ORD_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}