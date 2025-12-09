create or replace force editionable view halodb.vw_lk_mpd_device_reg_status (
    lk_mpd_device_reg_status_id,
    device_reg_status_code,
    device_reg_status_name,
    last_modified_date
) as
    select
        lk.lv_numval1         as lk_mpd_device_reg_status_id,
        lk.lv_charval2        as device_reg_status_code,
        lk.lv_charval1        as device_reg_status_name,
   --LK.LV_NUMVAL2         AS LV_NUMVAL2
        lk.last_modified_date as last_modified_date
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100589
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"99f977aeaa2ddfe31f3d357102a6bce6502c5648","type":"VIEW","name":"VW_LK_MPD_DEVICE_REG_STATUS","schemaName":"HALODB","sxml":""}