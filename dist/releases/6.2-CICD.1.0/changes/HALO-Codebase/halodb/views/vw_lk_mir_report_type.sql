-- liquibase formatted sql
-- changeset HALODB:1764329919048 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_report_type.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_report_type.sql:null:58539289f1cece77cb60d061c201538ec220f486:create

create or replace force editionable view halodb.vw_lk_mir_report_type (
    lk_mir_report_type_id,
    report_type_name,
    last_modified
) as
    select
        lk.lv_numval1                            as lk_mir_report_type_id,
        lk.lv_charval1                           as report_type_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 160
        and lk.entity_id = 1;

