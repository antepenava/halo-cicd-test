create or replace force editionable view interface_datamart.vw_lk_mir_device_class_mdd (
    device_class_mdd_id,
    device_class_mdd_name,
    last_modified_date
) as
    select
        lv_numval1                         device_class_mdd_id,
        lv_charval1                        device_class_mdd_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 165;


-- sqlcl_snapshot {"hash":"f8597379a1e31bb16e403a7a979b146927a485ac","type":"VIEW","name":"VW_LK_MIR_DEVICE_CLASS_MDD","schemaName":"INTERFACE_DATAMART","sxml":""}