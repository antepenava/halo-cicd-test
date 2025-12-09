-- liquibase formatted sql
-- changeset HALODB:1764329918628 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_internal_outcome.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_internal_outcome.sql:null:082a2217ed82b25479b9f469840fb899bf5b9cf9:create

create or replace force editionable view halodb.vw_lk_mir_internal_outcome (
    internal_outcome_id,
    internal_outcome_desc,
    last_modified
) as
    select
        lk.lv_numval1                            as internal_outcome_id,
        lk.lv_charval1                           as internal_outcome_desc,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 172
        and lk.entity_id = 1;

