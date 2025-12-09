-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329974061 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_device_class_mdd.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_device_class_mdd.sql:null:f8597379a1e31bb16e403a7a979b146927a485ac:create

create or replace force editionable view interface_datamart.vw_lk_mir_device_class_mdd (
    device_class_mdd_id,
    device_class_mdd_name,
    last_modified_date
) as
    select
        lv_numval1                         device_class_mdd_id,
        lv_charval1                        device_class_mdd_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 165;

