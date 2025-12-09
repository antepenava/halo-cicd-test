-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329973912 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_device_class_ivdd.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_device_class_ivdd.sql:null:9c765e5532bbcf0b095dee0fee60a3a5b2ed83db:create

create or replace force editionable view interface_datamart.vw_lk_mir_device_class_ivdd (
    device_class_ivdd_id,
    device_class_ivdd_name,
    last_modified_date
) as
    select
        lv_numval1                         device_class_ivdd_id,
        lv_charval1                        device_class_ivdd_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 166;

