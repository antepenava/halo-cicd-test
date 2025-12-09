-- liquibase formatted sql
-- changeset HALODB:1764329917760 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_device_class.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_device_class.sql:null:03475d11c1c095a33681b7e67e10e85f844e2907:create

create or replace force editionable view halodb.vw_lk_mir_device_class (
    device_class_id,
    device_class_name,
    last_modified
) as
    select
        lv_numval1                         device_class_id,
        lv_charval1                        device_class_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 164
        and lk.entity_id = 1;

