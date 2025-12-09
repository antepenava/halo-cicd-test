-- liquibase formatted sql
-- changeset HALO:1764329079611 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_device_class_mdd.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_device_class_mdd.sql:null:ea9dd28fb7f97b40238d7899a377fd65fa56713f:create

create or replace force editionable view halo.vw_lk_mir_device_class_mdd (
    lk_mir_device_class_mdd_id,
    device_class_mdd_name,
    last_modified
) as
    select
        lv_numval1                         lk_mir_device_class_mdd_id,
        lv_charval1                        device_class_mdd_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 165;

