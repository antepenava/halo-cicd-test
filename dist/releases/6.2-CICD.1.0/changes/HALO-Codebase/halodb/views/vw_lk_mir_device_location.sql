-- liquibase formatted sql
-- changeset HALODB:1764329918107 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_device_location.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_device_location.sql:null:9e355c8349c82503d29d7cdd9e3be055b9b4af51:create

create or replace force editionable view halodb.vw_lk_mir_device_location (
    lk_mir_device_location_id,
    device_location_name,
    last_modified
) as
    select
        lv_numval1                         as lk_mir_device_location_id,
        lv_charval1                        as device_location_name,
        nvl(lv_lastchanged, lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 169
        and lk.entity_id = 1;

