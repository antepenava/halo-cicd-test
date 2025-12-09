create or replace force editionable view halodb.vw_lk_mir_device_class_ivdr (
    lk_mir_device_class_ivdr_id,
    device_class_ivdr_name
) as
    select
        lv_numval1  as lk_mir_device_class_ivdr_id,
        lv_charval1 as device_class_ivdr_name
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 168
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"3c43dcaf796f728433dca3ef6a1a8f44668c6d49","type":"VIEW","name":"VW_LK_MIR_DEVICE_CLASS_IVDR","schemaName":"HALODB","sxml":""}