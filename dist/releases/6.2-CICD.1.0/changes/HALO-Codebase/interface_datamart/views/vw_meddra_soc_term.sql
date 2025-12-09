-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329981929 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_soc_term.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_soc_term.sql:null:542321a66dd2aa7623db22a75ccf5f18bdf33666:create

create or replace force editionable view interface_datamart.vw_meddra_soc_term (
    meddra_soc_term_id,
    meddra_version,
    language_code,
    soc_code,
    soc_name,
    soc_name_simplified,
    soc_abbrev,
    soc_whoart_code,
    soc_harts_code,
    soc_costart_sym,
    soc_icd9_code,
    soc_icd9cm_code,
    soc_icd10_code,
    soc_jart_code,
    comment_soc_term,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_soc_term_id,
        src.meddra_version,
        src.language_code,
        src.soc_code,
        src.soc_name,
        src.soc_name_simplified,
        src.soc_abbrev,
        src.soc_whoart_code,
        src.soc_harts_code,
        src.soc_costart_sym,
        src.soc_icd9_code,
        src.soc_icd9cm_code,
        src.soc_icd10_code,
        src.soc_jart_code,
        src.comment_soc_term,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_soc_term src;

