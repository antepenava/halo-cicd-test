-- liquibase formatted sql
-- changeset HALODB:1764329924529 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_seq_pref_term.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_seq_pref_term.sql:null:fd9bd2c2834c0504e70414e134b80032b599e5ba:create

create or replace force editionable view halodb.vw_meddra_seq_pref_term (
    meddra_seq_pref_term_id,
    meddra_version,
    language_code,
    pt_version_date,
    pt_action_code,
    pt_mod_fld_num,
    pt_code,
    pt_name,
    primary_hlt_code,
    pt_soc_code,
    pt_whoart_code,
    pt_harts_code,
    pt_costart_sym,
    pt_icd9_code,
    pt_icd9cm_code,
    pt_icd10_code,
    pt_jart_code,
    gender_specific_flag,
    pt_name_simplified,
    comment_seq_pref_term,
    last_modified_date
) as
    select
        src.meddra_seq_pref_term_id,
        src.meddra_version,
        src.language_code,
        src.pt_version_date,
        src.pt_action_code,
        src.pt_mod_fld_num,
        src.pt_code,
        src.pt_name,
        src.primary_hlt_code,
        src.pt_soc_code,
        src.pt_whoart_code,
        src.pt_harts_code,
        src.pt_costart_sym,
        src.pt_icd9_code,
        src.pt_icd9cm_code,
        src.pt_icd10_code,
        src.pt_jart_code,
        src.gender_specific_flag,
        src.pt_name_simplified,
        src.comment_seq_pref_term,
        src.last_modified_date
    from
        halodb.meddra_seq_pref_term src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

