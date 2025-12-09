create or replace force editionable view halodb.vw_lk_mir_device_class_mdr (
    device_class_mdr_id,
    device_class_mdr_name,
    last_modified
) as
    select
        lv_numval1                         as device_class_mdr_id,
        lv_charval1                        as device_class_mdr_name,
        nvl(lv_lastchanged, lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 167
        and lk.entity_id = 1;


-- sqlcl_snapshot {"hash":"bf49a7ab24618ad35d07562136666ac15c091dec","type":"VIEW","name":"VW_LK_MIR_DEVICE_CLASS_MDR","schemaName":"HALODB","sxml":""}