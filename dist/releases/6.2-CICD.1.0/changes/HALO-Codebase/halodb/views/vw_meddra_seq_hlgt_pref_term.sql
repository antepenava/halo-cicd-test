-- liquibase formatted sql
-- changeset HALODB:1764329924225 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_seq_hlgt_pref_term.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_seq_hlgt_pref_term.sql:null:52f221a232f78f91056bc8b37cd7bf9fca98c5a5:create

create or replace force editionable view halodb.vw_meddra_seq_hlgt_pref_term (
    meddra_seq_hlgt_pref_term_id,
    meddra_version,
    language_code,
    hlgt_version_date,
    hlgt_action_code,
    hlgt_mod_fld_num,
    hlgt_code,
    hlgt_name,
    primary_soc_code,
    hlgt_whoart_code,
    hlgt_harts_code,
    hlgt_costart_sym,
    hlgt_icd9_code,
    hlgt_icd9cm_code,
    hlgt_icd10_code,
    hlgt_jart_code,
    hlgt_name_simplified,
    comment_seq_hlgt_pref_term,
    last_modified_date
) as
    select
        src.meddra_seq_hlgt_pref_term_id,
        src.meddra_version,
        src.language_code,
        src.hlgt_version_date,
        src.hlgt_action_code,
        src.hlgt_mod_fld_num,
        src.hlgt_code,
        src.hlgt_name,
        src.primary_soc_code,
        src.hlgt_whoart_code,
        src.hlgt_harts_code,
        src.hlgt_costart_sym,
        src.hlgt_icd9_code,
        src.hlgt_icd9cm_code,
        src.hlgt_icd10_code,
        src.hlgt_jart_code,
        src.hlgt_name_simplified,
        src.comment_seq_hlgt_pref_term,
        src.last_modified_date
    from
        halodb.meddra_seq_hlgt_pref_term src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

