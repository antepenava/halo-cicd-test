-- liquibase formatted sql
-- changeset HALODB:1764329918259 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_device_usage.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_device_usage.sql:null:66c6dd6ddaa52be4edd7f0c4e12cb758846b5c88:create

create or replace force editionable view halodb.vw_lk_mir_device_usage (
    lk_mir_device_usage_id,
    device_usage_name,
    last_modified
) as
    select
        lk.lv_numval1                            as lk_mir_device_usage_id,
        lk.lv_charval1                           as device_usage_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 171
        and lk.entity_id = 1;

