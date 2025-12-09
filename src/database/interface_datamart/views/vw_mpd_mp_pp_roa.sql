create or replace force editionable view interface_datamart.vw_mpd_mp_pp_roa (
    mpd_mp_pp_roa_id,
    mpd_mp_pp_id,
    mpd_st_admin_route_id,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_mp_pp_roa_id,
        src.mpd_mp_pp_id,
        src.mpd_st_admin_route_id,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_mp_pp_roa src;


-- sqlcl_snapshot {"hash":"494ffb9fe772525ad31001e0c1a292d3362929b4","type":"VIEW","name":"VW_MPD_MP_PP_ROA","schemaName":"INTERFACE_DATAMART","sxml":""}