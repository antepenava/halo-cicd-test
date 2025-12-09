create or replace force editionable view interface_datamart.vw_lk_mir_device_class_ivdd (
    device_class_ivdd_id,
    device_class_ivdd_name,
    last_modified_date
) as
    select
        lv_numval1                         device_class_ivdd_id,
        lv_charval1                        device_class_ivdd_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 166;


-- sqlcl_snapshot {"hash":"9c765e5532bbcf0b095dee0fee60a3a5b2ed83db","type":"VIEW","name":"VW_LK_MIR_DEVICE_CLASS_IVDD","schemaName":"INTERFACE_DATAMART","sxml":""}