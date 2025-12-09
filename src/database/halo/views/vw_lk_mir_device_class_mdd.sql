create or replace force editionable view halo.vw_lk_mir_device_class_mdd (
    lk_mir_device_class_mdd_id,
    device_class_mdd_name,
    last_modified
) as
    select
        lv_numval1                         lk_mir_device_class_mdd_id,
        lv_charval1                        device_class_mdd_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 165;


-- sqlcl_snapshot {"hash":"ea9dd28fb7f97b40238d7899a377fd65fa56713f","type":"VIEW","name":"VW_LK_MIR_DEVICE_CLASS_MDD","schemaName":"HALO","sxml":""}