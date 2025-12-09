-- liquibase formatted sql
-- changeset HALODB:1764329925714 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_soc_term.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_soc_term.sql:null:beeedef27e93a2d02f2219d96e4a70b9a73bdc25:create

create or replace force editionable view halodb.vw_meddra_soc_term (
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
    last_modified_date,
    comment_soc_term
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
        src.last_modified_date,
        src.comment_soc_term
    from
        halodb.meddra_soc_term src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

