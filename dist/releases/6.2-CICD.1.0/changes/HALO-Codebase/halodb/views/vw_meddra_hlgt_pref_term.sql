-- liquibase formatted sql
-- changeset HALODB:1764329923137 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_hlgt_pref_term.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_hlgt_pref_term.sql:null:9535a2f3c67dbf534ed6a1ba305212e401585b4c:create

create or replace force editionable view halodb.vw_meddra_hlgt_pref_term (
    meddra_hlgt_pref_term_id,
    meddra_version,
    language_code,
    hlgt_code,
    hlgt_name,
    hlgt_name_simplified,
    hlgt_whoart_code,
    hlgt_harts_code,
    hlgt_costart_sym,
    hlgt_icd9_code,
    hlgt_icd9cm_code,
    hlgt_icd10_code,
    hlgt_jart_code,
    primary_soc_code,
    comment_hlgt_pref_term,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_hlgt_pref_term_id,
        src.meddra_version,
        src.language_code,
        src.hlgt_code,
        src.hlgt_name,
        src.hlgt_name_simplified,
        src.hlgt_whoart_code,
        src.hlgt_harts_code,
        src.hlgt_costart_sym,
        src.hlgt_icd9_code,
        src.hlgt_icd9cm_code,
        src.hlgt_icd10_code,
        src.hlgt_jart_code,
        src.primary_soc_code,
        src.comment_hlgt_pref_term,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.meddra_hlgt_pref_term src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

