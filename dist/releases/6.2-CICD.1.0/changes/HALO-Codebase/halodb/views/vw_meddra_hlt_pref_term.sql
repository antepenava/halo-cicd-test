-- liquibase formatted sql
-- changeset HALODB:1764329923393 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_hlt_pref_term.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_hlt_pref_term.sql:null:49bb3ea6daaf2a7bca2864644b1c985ae841023f:create

create or replace force editionable view halodb.vw_meddra_hlt_pref_term (
    meddra_hlt_pref_term_id,
    meddra_version,
    language_code,
    hlt_code,
    hlt_name,
    hlt_name_simplified,
    primary_hlgt_code,
    hlt_whoart_code,
    hlt_harts_code,
    hlt_costart_sym,
    hlt_icd9_code,
    hlt_icd9cm_code,
    hlt_icd10_code,
    hlt_jart_code,
    comment_hlt_pref_term,
    last_modified_date
) as
    select
        src.meddra_hlt_pref_term_id,
        src.meddra_version,
        src.language_code,
        src.hlt_code,
        src.hlt_name,
        src.hlt_name_simplified,
        src.primary_hlgt_code,
        src.hlt_whoart_code,
        src.hlt_harts_code,
        src.hlt_costart_sym,
        src.hlt_icd9_code,
        src.hlt_icd9cm_code,
        src.hlt_icd10_code,
        src.hlt_jart_code,
        src.comment_hlt_pref_term,
        src.last_modified_date
    from
        halodb.meddra_hlt_pref_term src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

