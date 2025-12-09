create or replace force editionable view halodb.vw_imdrf_delete_log (
    pk,
    imdrf_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.imdrf_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.imdrf_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"dfd938ed233608b717b118f0ab5cdf1652705102","type":"VIEW","name":"VW_IMDRF_DELETE_LOG","schemaName":"HALODB","sxml":""}