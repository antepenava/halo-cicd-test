create or replace force editionable view halodb.vw_gom_multi_tenant_data_sharing (
    id,
    source_tenant_id,
    target_tenant_id,
    module_ords_id,
    api_endpoint,
    created_date,
    last_modified_date,
    nullified_date,
    entity_id
) as
    select
        id,
        source_tenant_id,
        target_tenant_id,
        module_ords_id,
        api_endpoint,
        created_date,
        last_modified_date,
        nullified_date,
        src.entity_id
    from
        halodb.gom_multi_tenant_data_sharing src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"942f47125548a124078d8efcea12f82371608e1c","type":"VIEW","name":"VW_GOM_MULTI_TENANT_DATA_SHARING","schemaName":"HALODB","sxml":""}