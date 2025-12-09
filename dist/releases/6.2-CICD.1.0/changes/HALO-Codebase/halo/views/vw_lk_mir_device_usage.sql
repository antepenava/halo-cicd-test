-- liquibase formatted sql
-- changeset HALO:1764329079873 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_device_usage.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_device_usage.sql:null:74c0e9a38ff5397a9fb60c630f2b910d78e6fac1:create

create or replace force editionable view halo.vw_lk_mir_device_usage (
    lk_mir_device_usage_id,
    device_usage_name,
    last_modified
) as
    select
        lv_numval1                         lk_mir_device_usage_id,
        lv_charval1                        device_usage_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 171;

