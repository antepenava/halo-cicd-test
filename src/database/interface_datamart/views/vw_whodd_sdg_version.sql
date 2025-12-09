create or replace force editionable view interface_datamart.vw_whodd_sdg_version (
    whodd_sdg_version_id,
    version,
    short_version,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_sdg_version_id,
        src.version,
        src.short_version,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_sdg_version src;


-- sqlcl_snapshot {"hash":"8e66df2c830701ed0c43ecab213eb4d7e9ba6fca","type":"VIEW","name":"VW_WHODD_SDG_VERSION","schemaName":"INTERFACE_DATAMART","sxml":""}