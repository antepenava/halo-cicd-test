-- liquibase formatted sql
-- changeset HALODB:1764329924448 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_seq_low_level_term.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_seq_low_level_term.sql:null:0db732286672e0e4abb7990220313a3a8bc99bdf:create

create or replace force editionable view halodb.vw_meddra_seq_low_level_term (
    meddra_seq_low_level_term_id,
    meddra_version,
    language_code,
    llt_code,
    llt_name,
    llt_name_simplified,
    llt_version_date,
    llt_action_code,
    llt_mod_fld_num,
    llt_whoart_code,
    llt_harts_code,
    llt_costart_sym,
    llt_icd9_code,
    llt_icd9cm_code,
    llt_icd10_code,
    llt_currency,
    llt_jart_code,
    pt_code,
    comment_seq_low_level_term,
    last_modified_date
) as
    select
        src.meddra_seq_low_level_term_id,
        src.meddra_version,
        src.language_code,
        src.llt_code,
        src.llt_name,
        src.llt_name_simplified,
        src.llt_version_date,
        src.llt_action_code,
        src.llt_mod_fld_num,
        src.llt_whoart_code,
        src.llt_harts_code,
        src.llt_costart_sym,
        src.llt_icd9_code,
        src.llt_icd9cm_code,
        src.llt_icd10_code,
        src.llt_currency,
        src.llt_jart_code,
        src.pt_code,
        src.comment_seq_low_level_term,
        src.last_modified_date
    from
        halodb.meddra_seq_low_level_term src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

