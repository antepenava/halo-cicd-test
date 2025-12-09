-- liquibase formatted sql
-- changeset HALO:1764329080146 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_injury_status.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_injury_status.sql:null:fb580b397d5aacf153919e6d9567fb0b5970325d:create

create or replace force editionable view halo.vw_lk_mir_injury_status (
    injury_status_id,
    injury_status_name,
    last_modified
) as
    select
        lv_numval1                         injury_status_id,
        lv_charval1                        injury_status_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 181;

