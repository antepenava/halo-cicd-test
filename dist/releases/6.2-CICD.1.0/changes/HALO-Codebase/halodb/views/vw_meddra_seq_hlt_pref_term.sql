-- liquibase formatted sql
-- changeset HALODB:1764329924327 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_seq_hlt_pref_term.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_seq_hlt_pref_term.sql:null:a526c0b332e2a29ed3e5e0bd5b22326c8ab7d37c:create

create or replace force editionable view halodb.vw_meddra_seq_hlt_pref_term (
    meddra_seq_hlt_pref_term_id,
    meddra_version,
    language_code,
    hlt_version_date,
    hlt_action_code,
    hlt_mod_fld_num,
    hlt_code,
    hlt_name,
    primary_soc_code,
    hlt_whoart_code,
    hlt_harts_code,
    hlt_costart_sym,
    hlt_icd9_code,
    hlt_icd9cm_code,
    hlt_icd10_code,
    hlt_jart_code,
    hlt_name_simplified,
    comment_seq_hlt_pref_term,
    last_modified_date
) as
    select
        src.meddra_seq_hlt_pref_term_id,
        src.meddra_version,
        src.language_code,
        src.hlt_version_date,
        src.hlt_action_code,
        src.hlt_mod_fld_num,
        src.hlt_code,
        src.hlt_name,
        src.primary_soc_code,
        src.hlt_whoart_code,
        src.hlt_harts_code,
        src.hlt_costart_sym,
        src.hlt_icd9_code,
        src.hlt_icd9cm_code,
        src.hlt_icd10_code,
        src.hlt_jart_code,
        src.hlt_name_simplified,
        src.comment_seq_hlt_pref_term,
        src.last_modified_date
    from
        halodb.meddra_seq_hlt_pref_term src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

