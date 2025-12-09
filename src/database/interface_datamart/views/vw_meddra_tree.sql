create or replace force editionable view interface_datamart.vw_meddra_tree (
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
    last_modified_date,
    source_rowid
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
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_tree src;


-- sqlcl_snapshot {"hash":"7d907f9b47dd6f43417a7dc74f3cc7783108ab54","type":"VIEW","name":"VW_MEDDRA_TREE","schemaName":"INTERFACE_DATAMART","sxml":""}