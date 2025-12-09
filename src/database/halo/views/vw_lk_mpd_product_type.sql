create or replace force editionable view halo.vw_lk_mpd_product_type (
    lk_mpd_product_type_id,
    lk_mpd_product_type_coding_group,
    lk_mpd_product_type_code,
    lk_mpd_product_type_name
) as
    select
        lv_numval1  lk_mpd_product_type_id,
        lv_numval2  lk_mpd_product_type_coding_group,
        lv_charval2 lk_mpd_product_type_code,
        lv_charval1 lk_mpd_product_type_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100583;


-- sqlcl_snapshot {"hash":"ae8775c1f1d4298952de6f371434779cbb278162","type":"VIEW","name":"VW_LK_MPD_PRODUCT_TYPE","schemaName":"HALO","sxml":""}