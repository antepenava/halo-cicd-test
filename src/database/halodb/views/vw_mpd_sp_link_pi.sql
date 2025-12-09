create or replace force editionable view halodb.vw_mpd_sp_link_pi (
    mpd_sp_id,
    mpd_pi_id,
    created_date,
    nullified_date,
    halo_code_sp,
    halo_code_pi,
    sender_local_code,
    mpd_sp_link_pi_id,
    last_modified_date
) as
    select
        mpd_sp_id,
        mpd_pi_id,
        created_date,
        nullified_date,
        halo_code_sp,
        halo_code_pi,
        sender_local_code,
        mpd_sp_link_pi_id,
        last_modified_date
    from
        halodb.mpd_sp_link_pi
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"d7b5538d75bcdc38e06d3e63e83dffcce7bed550","type":"VIEW","name":"VW_MPD_SP_LINK_PI","schemaName":"HALODB","sxml":""}