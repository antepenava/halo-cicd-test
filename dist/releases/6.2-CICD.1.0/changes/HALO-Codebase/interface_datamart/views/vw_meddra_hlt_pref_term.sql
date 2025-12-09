-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329979309 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_hlt_pref_term.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_hlt_pref_term.sql:null:fa98f43f1d2c1fe4f1f734bcdab55cbcbb45e7df:create

create or replace force editionable view interface_datamart.vw_meddra_hlt_pref_term (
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
    last_modified_date,
    source_rowid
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
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_hlt_pref_term src;

