create or replace force editionable view halodb.vw_gmdn_ct_delete_log (
    pk,
    gmdn_ct_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gmdn_ct_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gmdn_ct_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"a5de1a35f9f50214f4060132742b54d35e2b7e6a","type":"VIEW","name":"VW_GMDN_CT_DELETE_LOG","schemaName":"HALODB","sxml":""}