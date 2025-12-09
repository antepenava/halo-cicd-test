create or replace force editionable view halodb.vw_lk_mir_device_class_mdd (
    lk_mir_device_class_mdd_id,
    device_class_mdd_name,
    last_modified
) as
    select
        lv_numval1                         as lk_mir_device_class_mdd_id,
        lv_charval1                        as device_class_mdd_name,
        nvl(lv_lastchanged, lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 165
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"882e3a33b8974499c74858e805ed708090dc18a6","type":"VIEW","name":"VW_LK_MIR_DEVICE_CLASS_MDD","schemaName":"HALODB","sxml":""}