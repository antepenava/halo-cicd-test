-- liquibase formatted sql
-- changeset HALODB:1764329919324 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_status_reporter.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_status_reporter.sql:null:fb6b2b4e8f021990fcd759c01a460e6e0ec7944b:create

create or replace force editionable view halodb.vw_lk_mir_status_reporter (
    status_reporter_id,
    status_reporter,
    last_modified
) as
    select
        lk.lv_numval1                            as status_reporter_id,
        lk.lv_charval1                           as status_reporter,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 178
        and lk.entity_id = 1;

