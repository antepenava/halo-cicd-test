create or replace force editionable view halodb.vw_lk_mir_device_class (
    device_class_id,
    device_class_name,
    last_modified
) as
    select
        lv_numval1                         device_class_id,
        lv_charval1                        device_class_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 164
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"03475d11c1c095a33681b7e67e10e85f844e2907","type":"VIEW","name":"VW_LK_MIR_DEVICE_CLASS","schemaName":"HALODB","sxml":""}