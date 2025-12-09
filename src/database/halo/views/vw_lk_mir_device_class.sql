create or replace force editionable view halo.vw_lk_mir_device_class (
    device_class_id,
    device_class_name,
    last_modified
) as
    select
        lv_numval1                         device_class_id,
        lv_charval1                        device_class_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 164;


-- sqlcl_snapshot {"hash":"02889a7a23acc9a2a876ccdc0811271e1f25aa62","type":"VIEW","name":"VW_LK_MIR_DEVICE_CLASS","schemaName":"HALO","sxml":""}