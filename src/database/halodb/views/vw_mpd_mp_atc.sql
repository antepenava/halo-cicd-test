create or replace force editionable view halodb.vw_mpd_mp_atc (
    mpd_mp_id,
    mpd_st_atc_id,
    atc_code,
    sender_local_code,
    mpd_mp_atc_id,
    last_modified_date
) as
    select
        src.mpd_mp_id,
        src.mpd_st_atc_id,
        src.atc_code,
        src.sender_local_code,
        src.mpd_mp_atc_id,
        src.last_modified_date
    from
        halodb.mpd_mp_atc src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"ce90521f1db68547f5edb5bab0bddba191e73c42","type":"VIEW","name":"VW_MPD_MP_ATC","schemaName":"HALODB","sxml":""}