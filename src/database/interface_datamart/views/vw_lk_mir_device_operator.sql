create or replace force editionable view interface_datamart.vw_lk_mir_device_operator (
    device_operator_id,
    device_operator_name,
    last_modified_date
) as
    select
        lv_numval1                         device_operator_id,
        lv_charval1                        device_operator_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 170;


-- sqlcl_snapshot {"hash":"2ce7448c165450342ae56cd3fa085c66225107e8","type":"VIEW","name":"VW_LK_MIR_DEVICE_OPERATOR","schemaName":"INTERFACE_DATAMART","sxml":""}