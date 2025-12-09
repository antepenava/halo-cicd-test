-- liquibase formatted sql
-- changeset HALODB:1764329925558 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_soc_hlgt_comp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_soc_hlgt_comp.sql:null:67e4065713c30e1ae5bd5e6aaa5a3faedca35749:create

create or replace force editionable view halodb.vw_meddra_soc_hlgt_comp (
    meddra_soc_hlgt_comp_id,
    meddra_version,
    language_code,
    soc_code,
    hlgt_code,
    last_modified_date
) as
    select
        src.meddra_soc_hlgt_comp_id,
        src.meddra_version,
        src.language_code,
        src.soc_code,
        src.hlgt_code,
        src.last_modified_date
    from
        halodb.meddra_soc_hlgt_comp src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

