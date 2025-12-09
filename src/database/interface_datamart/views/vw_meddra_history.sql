create or replace force editionable view interface_datamart.vw_meddra_history (
    meddra_history_id,
    meddra_version,
    language_code,
    term_code,
    term_name,
    term_addition_version,
    term_type,
    llt_currency,
    action,
    comment_history,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_history_id,
        src.meddra_version,
        src.language_code,
        src.term_code,
        src.term_name,
        src.term_addition_version,
        src.term_type,
        src.llt_currency,
        src.action,
        src.comment_history,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_history src;


-- sqlcl_snapshot {"hash":"0003deb658ddb048049b192d41f749be21b867ba","type":"VIEW","name":"VW_MEDDRA_HISTORY","schemaName":"INTERFACE_DATAMART","sxml":""}