create or replace force editionable view interface_datamart.vw_lk_mpd_concentration_unit (
    concentration_unit_id,
    concentration_unit_code,
    concentration_unit_symbol,
    concentration_unit_name,
    last_modified_date
) as
    select
        src.lk_mpd_concentration_unit_id     as concentration_unit_id,
        src.lk_mpd_concentration_unit_code   as concentration_unit_code,
        src.lk_mpd_concentration_unit_symbol as concentration_unit_symbol,
        src.lk_mpd_concentration_unit_name   as concentration_unit_name,
        src.last_modified_date               as last_modified_date
    from
        halodb.vw_lk_mpd_concentration_unit src;


-- sqlcl_snapshot {"hash":"dd0237ad2eb2acda597cb39af7841ee8859102bc","type":"VIEW","name":"VW_LK_MPD_CONCENTRATION_UNIT","schemaName":"INTERFACE_DATAMART","sxml":""}