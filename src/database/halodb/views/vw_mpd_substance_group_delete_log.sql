create or replace force editionable view halodb.vw_mpd_substance_group_delete_log (
    pk,
    mpd_substance_group_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_substance_group_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_substance_group_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"f28008be2d30abc86175bce3a290fbe263ec86e5","type":"VIEW","name":"VW_MPD_SUBSTANCE_GROUP_DELETE_LOG","schemaName":"HALODB","sxml":""}