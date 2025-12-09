-- liquibase formatted sql
-- changeset HALO:1764329080877 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_status_reporter.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_status_reporter.sql:null:b1d109503f476cad4eef666a1380f68e0def9a20:create

create or replace force editionable view halo.vw_lk_mir_status_reporter (
    status_reporter_id,
    status_reporter,
    last_modified
) as
    select
        lv_numval1                         status_reporter_id,
        lv_charval1                        status_reporter,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 178;

