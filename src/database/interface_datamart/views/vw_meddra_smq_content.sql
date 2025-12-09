create or replace force editionable view interface_datamart.vw_meddra_smq_content (
    meddra_smq_content_id,
    meddra_version,
    language_code,
    smq_code,
    term_code,
    term_level,
    term_scope,
    term_category,
    term_weight,
    term_status,
    term_addition_version,
    term_last_modified_version,
    comment_smq_content,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_smq_content_id,
        src.meddra_version,
        src.language_code,
        src.smq_code,
        src.term_code,
        src.term_level,
        src.term_scope,
        src.term_category,
        src.term_weight,
        src.term_status,
        src.term_addition_version,
        src.term_last_modified_version,
        src.comment_smq_content,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_smq_content src;


-- sqlcl_snapshot {"hash":"c54258ccc7c6564c16d19bb46e095bc9b165c5ed","type":"VIEW","name":"VW_MEDDRA_SMQ_CONTENT","schemaName":"INTERFACE_DATAMART","sxml":""}