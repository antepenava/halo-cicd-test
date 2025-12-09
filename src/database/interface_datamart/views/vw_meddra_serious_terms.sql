create or replace force editionable view interface_datamart.vw_meddra_serious_terms (
    meddra_serious_terms_id,
    term,
    term_level,
    language_code,
    comment_serious_terms,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_serious_terms_id,
        src.term,
        src.term_level,
        src.language_code,
        src.comment_serious_terms,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_serious_terms src;


-- sqlcl_snapshot {"hash":"a22aa68b1165375dcaec2d6ee26a635a9c017052","type":"VIEW","name":"VW_MEDDRA_SERIOUS_TERMS","schemaName":"INTERFACE_DATAMART","sxml":""}