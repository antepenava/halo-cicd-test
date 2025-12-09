create or replace force editionable view interface_datamart.vw_whodd_c_link_korea_version (
    whodd_c_link_korea_version_id,
    version,
    short_version,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_link_korea_version_id,
        src.version,
        src.short_version,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_link_korea_version src;


-- sqlcl_snapshot {"hash":"57978c35ce6dac5302cecb4e9d9e3b0884d57d21","type":"VIEW","name":"VW_WHODD_C_LINK_KOREA_VERSION","schemaName":"INTERFACE_DATAMART","sxml":""}