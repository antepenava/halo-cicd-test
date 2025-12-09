create or replace force editionable view halodb.vw_mpd_st_pharm_form_delete_log (
    pk,
    mpd_st_pharm_form_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_st_pharm_form_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_st_pharm_form_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"03ec5ec22dc65057a7e6714469ce51367ee3eec4","type":"VIEW","name":"VW_MPD_ST_PHARM_FORM_DELETE_LOG","schemaName":"HALODB","sxml":""}