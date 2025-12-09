-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329974141 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_device_class_mdr.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_device_class_mdr.sql:null:7c54a14d646ab22e34cd78dbb42a12ddf10da8f2:create

create or replace force editionable view interface_datamart.vw_lk_mir_device_class_mdr (
    device_class_mdr_id,
    device_class_mdr_name,
    last_modified_date
) as
    select
        lv_numval1                         device_class_mdr_id,
        lv_charval1                        device_class_mdr_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 167;

