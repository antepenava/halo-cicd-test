-- liquibase formatted sql
-- changeset HALODB:1764329917822 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_device_class_ivdd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_device_class_ivdd.sql:null:d1e51e4742d245ff1e4f845348d473a3f7b04501:create

create or replace force editionable view halodb.vw_lk_mir_device_class_ivdd (
    lk_mir_device_class_ivdd_id,
    device_class_ivdd_name,
    last_modified
) as
    select
        lv_numval1                         as lk_mir_device_class_ivdd_id,
        lv_charval1                        as device_class_ivdd_name,
        nvl(lv_lastchanged, lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 166
        and lk.entity_id = 1;

