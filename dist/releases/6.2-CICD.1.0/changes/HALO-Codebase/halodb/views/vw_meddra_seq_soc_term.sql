-- liquibase formatted sql
-- changeset HALODB:1764329924672 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_seq_soc_term.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_seq_soc_term.sql:null:4590780b58765c7e9fdb377de424c1c92cbeb25c:create

create or replace force editionable view halodb.vw_meddra_seq_soc_term (
    meddra_seq_soc_term_id,
    meddra_version,
    language_code,
    soc_version_date,
    soc_action_code,
    soc_mod_fld_num,
    soc_code,
    soc_name,
    soc_abbrev,
    soc_whoart_code,
    soc_harts_code,
    soc_costart_sym,
    soc_icd9_code,
    soc_icd9cm_code,
    soc_icd10_code,
    soc_jart_code,
    soc_name_simplified,
    comment_seq_soc_term,
    last_modified_date
) as
    select
        src.meddra_seq_soc_term_id,
        src.meddra_version,
        src.language_code,
        src.soc_version_date,
        src.soc_action_code,
        src.soc_mod_fld_num,
        src.soc_code,
        src.soc_name,
        src.soc_abbrev,
        src.soc_whoart_code,
        src.soc_harts_code,
        src.soc_costart_sym,
        src.soc_icd9_code,
        src.soc_icd9cm_code,
        src.soc_icd10_code,
        src.soc_jart_code,
        src.soc_name_simplified,
        src.comment_seq_soc_term,
        src.last_modified_date
    from
        halodb.meddra_seq_soc_term src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

