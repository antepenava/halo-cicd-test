create or replace force editionable view interface_datamart.vw_mpd_mp_atc (
    mpd_mp_atc_id,
    mpd_mp_id,
    mpd_st_atc_id,
    atc_code,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_mp_atc_id,
        src.mpd_mp_id,
        src.mpd_st_atc_id,
        src.atc_code,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_mp_atc src;


-- sqlcl_snapshot {"hash":"ede5a40d93bd7880748830d9bf5b7be33a133024","type":"VIEW","name":"VW_MPD_MP_ATC","schemaName":"INTERFACE_DATAMART","sxml":""}