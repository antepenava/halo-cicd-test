-- liquibase formatted sql
-- changeset HALODB:1764329923021 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_hlgt_hlt_comp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_hlgt_hlt_comp.sql:null:e989eb3367f1bafd79f596d213c6d4942d3ade0a:create

create or replace force editionable view halodb.vw_meddra_hlgt_hlt_comp (
    meddra_hlgt_hlt_comp_id,
    meddra_version,
    language_code,
    hlgt_code,
    hlt_code,
    last_modified_date
) as
    select
        src.meddra_hlgt_hlt_comp_id,
        src.meddra_version,
        src.language_code,
        src.hlgt_code,
        src.hlt_code,
        src.last_modified_date
    from
        halodb.meddra_hlgt_hlt_comp src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

