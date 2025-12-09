create or replace force editionable view halo.vw_lk_mpd_concentration_type (
    concentration_type_id,
    concentration_type_code,
    concentration_type_name
) as
    select
        lv_numval1  concentration_type_id,
        lv_charval2 concentration_type_code,
        lv_charval1 concentration_type_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100578;


-- sqlcl_snapshot {"hash":"879ba0ce225da5a31d58ec58106f564e7d46c58f","type":"VIEW","name":"VW_LK_MPD_CONCENTRATION_TYPE","schemaName":"HALO","sxml":""}