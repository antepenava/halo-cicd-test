create or replace force editionable view halodb.vw_lk_mir_device_operator (
    lk_mir_device_location_id,
    device_class_location_name
) as
    select
        lk.lv_numval1  as lk_mir_device_location_id,
        lk.lv_charval1 as device_class_location_name
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 170
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"799cf7e6fc9237d1ff9f53d089e7201f2a275bf6","type":"VIEW","name":"VW_LK_MIR_DEVICE_OPERATOR","schemaName":"HALODB","sxml":""}