-- liquibase formatted sql
-- changeset HALODB:1764329923264 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_hlt_pref_comp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_hlt_pref_comp.sql:null:04854cb615cb3a9f13c7f2114c05bbe64f615cc5:create

create or replace force editionable view halodb.vw_meddra_hlt_pref_comp (
    meddra_hlt_pref_comp_id,
    meddra_version,
    language_code,
    hlt_code,
    pt_code,
    last_modified_date
) as
    select
        src.meddra_hlt_pref_comp_id,
        src.meddra_version,
        src.language_code,
        src.hlt_code,
        src.pt_code,
        src.last_modified_date
    from
        halodb.meddra_hlt_pref_comp src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

