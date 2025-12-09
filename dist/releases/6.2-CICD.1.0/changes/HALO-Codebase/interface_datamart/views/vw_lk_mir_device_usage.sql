-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329974363 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_device_usage.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_device_usage.sql:null:95a2632f6fdf49ea5a292607adc05337c742c151:create

create or replace force editionable view interface_datamart.vw_lk_mir_device_usage (
    device_usage_id,
    device_usage_name,
    last_modified_date
) as
    select
        lv_numval1                         device_usage_id,
        lv_charval1                        device_usage_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 171;

