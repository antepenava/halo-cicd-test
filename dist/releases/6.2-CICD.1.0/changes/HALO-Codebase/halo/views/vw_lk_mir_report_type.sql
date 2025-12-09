-- liquibase formatted sql
-- changeset HALO:1764329080625 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_report_type.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_report_type.sql:null:751d0b051d674eed75b2e4d7228d093e74ad712b:create

create or replace force editionable view halo.vw_lk_mir_report_type (
    lk_mir_report_type_id,
    report_type_name,
    last_modified
) as
    select
        lv_numval1                         lk_mir_report_type_id,
        lv_charval1                        report_type_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 160;

