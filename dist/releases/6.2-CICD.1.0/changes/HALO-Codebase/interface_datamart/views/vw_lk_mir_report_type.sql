-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329975059 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_report_type.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_report_type.sql:null:83b439a441acb60a29fccab3ee39d896fd071876:create

create or replace force editionable view interface_datamart.vw_lk_mir_report_type (
    report_type_id,
    report_type_name,
    last_modified_date
) as
    select
        lv_numval1                         report_type_id,
        lv_charval1                        report_type_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 160;

