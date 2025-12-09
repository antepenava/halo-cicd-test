create or replace force editionable view halodb.vw_lk_mpd_concentration (
    mpd_concentration_id,
    mpd_concentration_code,
    mpd_concentration_name,
    last_modified_date
) as
    select
        lk.lv_numval1         as mpd_concentration_id,
        lk.lv_charval2        as mpd_concentration_code,
        lk.lv_charval1        as mpd_concentration_name,
        lk.last_modified_date as last_modified_date
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100578
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"7dd34f4df4ab0a90ae27b693390afab2e7a3297b","type":"VIEW","name":"VW_LK_MPD_CONCENTRATION","schemaName":"HALODB","sxml":""}