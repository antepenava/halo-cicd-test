create or replace force editionable view halodb.vw_mir_dev_distrib_country_delete_log (
    pk,
    mir_dev_distrib_country_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_dev_distrib_country_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_dev_distrib_country_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"976dc6d2bf06c42581c32c0511ea3d5fee4b3ab9","type":"VIEW","name":"VW_MIR_DEV_DISTRIB_COUNTRY_DELETE_LOG","schemaName":"HALODB","sxml":""}