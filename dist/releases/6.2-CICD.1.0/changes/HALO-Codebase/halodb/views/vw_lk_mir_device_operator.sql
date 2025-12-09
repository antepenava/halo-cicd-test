-- liquibase formatted sql
-- changeset HALODB:1764329918176 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_device_operator.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_device_operator.sql:null:799cf7e6fc9237d1ff9f53d089e7201f2a275bf6:create

create or replace force editionable view halodb.vw_lk_mir_device_operator (
    lk_mir_device_location_id,
    device_class_location_name
) as
    select
        lk.lv_numval1  as lk_mir_device_location_id,
        lk.lv_charval1 as device_class_location_name
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 170
        and lk.entity_id = 1;

