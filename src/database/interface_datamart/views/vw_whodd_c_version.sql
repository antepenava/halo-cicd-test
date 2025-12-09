create or replace force editionable view interface_datamart.vw_whodd_c_version (
    whodd_c_version_id,
    version,
    short_version,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_version_id,
        src.version,
        src.short_version,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_version src;


-- sqlcl_snapshot {"hash":"2768634f87a0ce5de7d14e50c399e979d11c8f4c","type":"VIEW","name":"VW_WHODD_C_VERSION","schemaName":"INTERFACE_DATAMART","sxml":""}