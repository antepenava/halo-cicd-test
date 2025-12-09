create or replace force editionable view halo.vw_lk_mpd_auth_status (
    lk_mpd_auth_status_id,
    lk_mpd_auth_status_code,
    lk_mpd_auth_status_name,
    lk_mpd_auth_status_valid_ma
) as
    select
        lv_numval1  lk_mpd_auth_status_id,
        lv_charval2 lk_mpd_auth_status_code,
        lv_charval1 lk_mpd_auth_status_name,
        lv_numval2  lk_mpd_auth_status_valid_ma
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100580;


-- sqlcl_snapshot {"hash":"fabc28885e551b496e1719240f4442c9d8572366","type":"VIEW","name":"VW_LK_MPD_AUTH_STATUS","schemaName":"HALO","sxml":""}