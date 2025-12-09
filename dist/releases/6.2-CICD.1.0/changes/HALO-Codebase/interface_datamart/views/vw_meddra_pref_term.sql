-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329979782 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_pref_term.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_pref_term.sql:null:f9e2bb4b96d848c8bf63ffb1b7a6f8a6f1089941:create

create or replace force editionable view interface_datamart.vw_meddra_pref_term (
    meddra_pref_term_id,
    meddra_version,
    language_code,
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
    serious_flag,
    comment_pref_term,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_pref_term_id,
        src.meddra_version,
        src.language_code,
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
        src.serious_flag,
        src.comment_pref_term,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_pref_term src;

