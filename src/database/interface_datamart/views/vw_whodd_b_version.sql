create or replace force editionable view interface_datamart.vw_whodd_b_version (
    whodd_b_version_id,
    version,
    short_version,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_b_version_id,
        src.version,
        src.short_version,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_b_version src;


-- sqlcl_snapshot {"hash":"03ea531276db2a193d251554a474e62147f5d29f","type":"VIEW","name":"VW_WHODD_B_VERSION","schemaName":"INTERFACE_DATAMART","sxml":""}