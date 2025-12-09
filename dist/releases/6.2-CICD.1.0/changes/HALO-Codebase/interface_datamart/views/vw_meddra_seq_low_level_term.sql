-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329980706 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_seq_low_level_term.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_seq_low_level_term.sql:null:ad8d3197f84d347baa978f1b003939e49b19de8f:create

create or replace force editionable view interface_datamart.vw_meddra_seq_low_level_term (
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
    last_modified_date,
    source_rowid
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
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_seq_low_level_term src;

