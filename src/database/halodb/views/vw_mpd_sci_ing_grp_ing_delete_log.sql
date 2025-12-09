create or replace force editionable view halodb.vw_mpd_sci_ing_grp_ing_delete_log (
    pk,
    mpd_sci_ing_grp_ing_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_sci_ing_grp_ing_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_sci_ing_grp_ing_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"addf0e1f6a13978c88ef1bf48ff7f1f1fea7f61c","type":"VIEW","name":"VW_MPD_SCI_ING_GRP_ING_DELETE_LOG","schemaName":"HALODB","sxml":""}