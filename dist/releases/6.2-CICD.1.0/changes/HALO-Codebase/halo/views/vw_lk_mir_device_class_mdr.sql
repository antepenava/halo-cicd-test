-- liquibase formatted sql
-- changeset HALO:1764329079682 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_device_class_mdr.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_device_class_mdr.sql:null:e39054104fc92194dbf0d71f85fb2dbb9b65d7f9:create

create or replace force editionable view halo.vw_lk_mir_device_class_mdr (
    device_class_mdr_id,
    device_class_mdr_name,
    last_modified
) as
    select
        lv_numval1                         device_class_mdr_id,
        lv_charval1                        device_class_mdr_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 167;

