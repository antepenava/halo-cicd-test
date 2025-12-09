-- liquibase formatted sql
-- changeset HALODB:1764329926244 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_tree.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_tree.sql:null:fd030433fb72d239d74bf7bb4d29d45050a45f52:create

create or replace force editionable view halodb.vw_meddra_tree (
    meddra_tree_id,
    fk_parent,
    meddra_version,
    language_code,
    meddra_level,
    meddra_code,
    parent_code,
    term,
    term_simplified,
    whoart_code,
    harts_code,
    costart_sym,
    icd9_code,
    icd9cm_code,
    icd10_code,
    currency,
    jart_code,
    gender_specific_flag,
    serious_flag,
    last_modified_date
) as
    select
        src.meddra_tree_id,
        src.fk_parent,
        src.meddra_version,
        src.language_code,
        src.meddra_level,
        src.meddra_code,
        src.parent_code,
        src.term,
        src.term_simplified,
        src.whoart_code,
        src.harts_code,
        src.costart_sym,
        src.icd9_code,
        src.icd9cm_code,
        src.icd10_code,
        src.currency,
        src.jart_code,
        src.gender_specific_flag,
        src.serious_flag,
        src.last_modified_date
    from
        halodb.meddra_tree src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

