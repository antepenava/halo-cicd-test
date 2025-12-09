create or replace force editionable view interface_datamart.vw_lk_mpd_concentration_type (
    concentration_type_id,
    concentration_type_code,
    concentration_type_name,
    last_modified_date
) as
    select
        src.concentration_type_id,
        src.concentration_type_code,
        src.concentration_type_name,
        src.last_modified_date
    from
        halodb.vw_lk_mpd_concentration_type src;


-- sqlcl_snapshot {"hash":"d9863bb9360d59432eedb57fadd843fcb90c8de8","type":"VIEW","name":"VW_LK_MPD_CONCENTRATION_TYPE","schemaName":"INTERFACE_DATAMART","sxml":""}