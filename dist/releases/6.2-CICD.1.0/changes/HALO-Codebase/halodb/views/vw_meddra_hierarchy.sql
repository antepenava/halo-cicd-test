-- liquibase formatted sql
-- changeset HALODB:1764329922778 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_hierarchy.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_hierarchy.sql:null:012c6989011952f2ef12fa9eb00ebe551bf4dd15:create

create or replace force editionable view halodb.vw_meddra_hierarchy (
    meddra_hierarchy_id,
    meddra_version,
    language_code,
    pt_code,
    hlt_code,
    hlgt_code,
    soc_code,
    pt_name,
    hlt_name,
    hlgt_name,
    soc_name,
    soc_abbrev,
    pt_soc_code,
    primary_soc_flag,
    gender_specific_flag,
    comment_hierarchy,
    last_modified_date
) as
    select
        src.meddra_hierarchy_id,
        src.meddra_version,
        src.language_code,
        src.pt_code,
        src.hlt_code,
        src.hlgt_code,
        src.soc_code,
        src.pt_name,
        src.hlt_name,
        src.hlgt_name,
        src.soc_name,
        src.soc_abbrev,
        src.pt_soc_code,
        src.primary_soc_flag,
        src.gender_specific_flag,
        src.comment_hierarchy,
        src.last_modified_date
    from
        halodb.meddra_hierarchy src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

