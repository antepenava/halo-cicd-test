-- liquibase formatted sql
-- changeset HALODB:1764329917317 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_adr_report_type.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_adr_report_type.sql:null:e4c802a9add901cb3bc7665fa1408e2ca54329be:create

create or replace force editionable view halodb.vw_lk_adr_report_type (
    code,
    coding_scope,
    description
) as
    select
        lv_numval1  code,
        lv_numval2  coding_scope,
        lv_charval1 description
    from
        halodb.vw_gom_lv src
    where
            src.lv_refid = 500
        and src.entity_id = 1;

