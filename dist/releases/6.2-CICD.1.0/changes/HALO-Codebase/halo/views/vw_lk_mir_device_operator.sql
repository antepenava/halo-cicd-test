-- liquibase formatted sql
-- changeset HALO:1764329079809 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_device_operator.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_device_operator.sql:null:a0e0f9442b0fcb6a8754b0c95c22fa989fd82fa4:create

create or replace force editionable view halo.vw_lk_mir_device_operator (
    lk_mir_device_location_id,
    device_class_location_name
) as
    select
        lv_numval1  lk_mir_device_location_id,
        lv_charval1 device_class_location_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 170;

