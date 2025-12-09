-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329974288 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_device_operator.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_device_operator.sql:null:2ce7448c165450342ae56cd3fa085c66225107e8:create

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

