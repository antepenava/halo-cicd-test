-- liquibase formatted sql
-- changeset HALO:1764329080217 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mir_internal_outcome.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mir_internal_outcome.sql:null:7cf867e3a0fb0e2e988842439412bbbb85020523:create

create or replace force editionable view halo.vw_lk_mir_internal_outcome (
    internal_outcome_id,
    internal_outcome_desc,
    last_modified
) as
    select
        lv_numval1                         internal_outcome_id,
        lv_charval1                        internal_outcome_desc,
        nvl(lv_lastchanged, lv_createtime) last_modified
    from
        halo.gom_lv lk
    where
        lv_refid = 172;

