create or replace force editionable view interface_datamart.vw_whodd_c_organization (
    whodd_c_organization_id,
    whodd_c_version_id,
    organization_id,
    name,
    country_code,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_organization_id,
        src.whodd_c_version_id,
        src.organization_id,
        src.name,
        src.country_code,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_organization src;


-- sqlcl_snapshot {"hash":"0b77c3f0f44ea331ba0ea0903e124bda4adf7ab3","type":"VIEW","name":"VW_WHODD_C_ORGANIZATION","schemaName":"INTERFACE_DATAMART","sxml":""}