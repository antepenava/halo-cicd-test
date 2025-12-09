-- liquibase formatted sql
-- changeset HALO:1764329079263 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_ce_mark.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_ce_mark.sql:null:2583cc8bc4b7997dab8d7f0289429949e6fc6e62:create

create or replace force editionable view halo.vw_lk_mir_ce_mark (
    ce_mark_id,
    ce_mark_name,
    last_modified
) as
    select
        lv_numval1                         ce_mark_id,
        lv_charval1                        ce_mark_name,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 182;

