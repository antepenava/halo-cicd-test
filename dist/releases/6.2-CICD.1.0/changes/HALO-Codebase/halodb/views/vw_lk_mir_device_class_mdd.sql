-- liquibase formatted sql
-- changeset HALODB:1764329917969 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_device_class_mdd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_device_class_mdd.sql:null:882e3a33b8974499c74858e805ed708090dc18a6:create

create or replace force editionable view halodb.vw_lk_mir_device_class_mdd (
    lk_mir_device_class_mdd_id,
    device_class_mdd_name,
    last_modified
) as
    select
        lv_numval1                         as lk_mir_device_class_mdd_id,
        lv_charval1                        as device_class_mdd_name,
        nvl(lv_lastchanged, lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 165
        and lk.entity_id = 1;

