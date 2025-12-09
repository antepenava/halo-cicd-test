create or replace force editionable view halodb.vw_lk_mpd_device_risk_classification (
    pk,
    code,
    description,
    last_modified_date
) as
    select
        lk.lv_numval1  pk,
        lk.lv_charval2 code,
        lk.lv_charval1 description,
   --LK.LV_NUMVAL2,
        lk.last_modified_date
    from
        halodb.gom_lv lk
    where
        lk.lv_refid = 100590;


-- sqlcl_snapshot {"hash":"b3fa562308a5b2f4fe0fe25dcbbd8788360a6f1a","type":"VIEW","name":"VW_LK_MPD_DEVICE_RISK_CLASSIFICATION","schemaName":"HALODB","sxml":""}