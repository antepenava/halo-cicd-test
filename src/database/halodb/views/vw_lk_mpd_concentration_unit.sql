create or replace force editionable view halodb.vw_lk_mpd_concentration_unit (
    lk_mpd_concentration_unit_id,
    lk_mpd_concentration_unit_code,
    lk_mpd_concentration_unit_symbol,
    lk_mpd_concentration_unit_name,
    last_modified_date
) as
    select
        lk.lv_numval1  lk_mpd_concentration_unit_id,
        lk.lv_charval2 lk_mpd_concentration_unit_code,
        lk.lv_charval1 lk_mpd_concentration_unit_symbol,
        lk.lv_charval3 lk_mpd_concentration_unit_name,
        lk.last_modified_date
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 513
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"c8fc41999124724466a031e4697d7fd22d94d930","type":"VIEW","name":"VW_LK_MPD_CONCENTRATION_UNIT","schemaName":"HALODB","sxml":""}