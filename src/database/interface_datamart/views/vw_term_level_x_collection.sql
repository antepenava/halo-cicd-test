create or replace force editionable view interface_datamart.vw_term_level_x_collection (
    term_level_x_collection_id,
    collection_id,
    collection_revision,
    meddra_version,
    language_code,
    term_name,
    code,
    term_level,
    selection_type,
    category,
    scope,
    weight,
    path,
    mq,
    last_modified_date,
    source_rowid
) as
    select
        src.term_level_x_collection_id,
        src.collection_id,
        src.collection_revision,
        src.meddra_version,
        src.language_code,
        src.term_name,
        src.code,
        src.term_level,
        src.selection_type,
        src.category,
        src.scope,
        src.weight,
        src.path,
        src.mq,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_term_level_x_collection src;


-- sqlcl_snapshot {"hash":"b47e84a532773e3315adb6733ae6bd39f4786b01","type":"VIEW","name":"VW_TERM_LEVEL_X_COLLECTION","schemaName":"INTERFACE_DATAMART","sxml":""}