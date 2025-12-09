-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329973845 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_device_class.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_device_class.sql:null:90029e7e0b31f15c45a83ab653c385b3bfd344b5:create

create or replace force editionable view interface_datamart.vw_lk_mir_device_class (
    device_class_id,
    device_class_name,
    last_modified_date
) as
    select
        lv_numval1                         device_class_id,
        lv_charval1                        device_class_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 164;

