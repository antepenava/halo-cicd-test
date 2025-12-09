create or replace force editionable view halo.vw_lk_mpd_concentration_unit (
    lk_mpd_concentration_unit_id,
    lk_mpd_concentration_unit_code,
    lk_mpd_concentration_unit_symbol,
    lk_mpd_concentration_unit_name
) as
    select
        lv_numval1  lk_mpd_concentration_unit_id,
        lv_charval2 lk_mpd_concentration_unit_code,
        lv_charval1 lk_mpd_concentration_unit_symbol,
        lv_charval3 lk_mpd_concentration_unit_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 513;


-- sqlcl_snapshot {"hash":"9256b1f520bd3b8c6e1bfc396390ab115dbbaf2a","type":"VIEW","name":"VW_LK_MPD_CONCENTRATION_UNIT","schemaName":"HALO","sxml":""}