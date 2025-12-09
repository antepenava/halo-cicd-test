-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329974214 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_device_location.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_device_location.sql:null:1de6ec8a73c6cb288658c8b079091976226da60f:create

create or replace force editionable view interface_datamart.vw_lk_mir_device_location (
    device_location_id,
    device_location_name,
    last_modified_date
) as
    select
        lv_numval1                         device_location_id,
        lv_charval1                        device_location_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 169;

