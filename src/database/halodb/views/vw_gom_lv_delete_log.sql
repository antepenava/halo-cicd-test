create or replace force editionable view halodb.vw_gom_lv_delete_log (
    pk,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp,
    lv_id
) as
    select
        src.pk,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp,
        src.lv_id
    from
        halodb.gom_lv_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"466c3c970f3c7739c41892c1d611a5e746fd1af0","type":"VIEW","name":"VW_GOM_LV_DELETE_LOG","schemaName":"HALODB","sxml":""}