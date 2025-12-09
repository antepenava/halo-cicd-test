-- liquibase formatted sql
-- changeset HALODB:1764329938246 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mv_gom_page161_drug_codes.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mv_gom_page161_drug_codes.sql:null:9c005fcb8f01d7fdf304aaa87732bddd5e00b054:create

create or replace force editionable view halodb.vw_mv_gom_page161_drug_codes (
    drugcode,
    child_id,
    child_revision
) as
    select
        drugcode,
        child_id,
        child_revision
    from
        halodb.mv_gom_page161_drug_codes
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

