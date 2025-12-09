create or replace force editionable view interface_datamart.vw_whodd_b_link_korea_version (
    whodd_b_link_korea_version_id,
    version,
    short_version,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_b_link_korea_version_id,
        src.version,
        src.short_version,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_b_link_korea_version src;


-- sqlcl_snapshot {"hash":"5c8fe46aa9e687dee49f9ba815f7e01c645b8116","type":"VIEW","name":"VW_WHODD_B_LINK_KOREA_VERSION","schemaName":"INTERFACE_DATAMART","sxml":""}