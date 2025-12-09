create or replace force editionable view interface_datamart.vw_gom_multi_tenant_data_sharing (
    id,
    module_ords_id,
    source_tenant_id,
    target_tenant_id,
    api_endpoint,
    created_date,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.module_ords_id,
        src.source_tenant_id,
        src.target_tenant_id,
        src.api_endpoint,
        src.created_date,
        src.nullified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_multi_tenant_data_sharing src;


-- sqlcl_snapshot {"hash":"878aa63ad6335c7019d516f123b38d50ec18d61e","type":"VIEW","name":"VW_GOM_MULTI_TENANT_DATA_SHARING","schemaName":"INTERFACE_DATAMART","sxml":""}