create or replace force editionable view interface_datamart.vw_gom_tenants (
    id,
    tenant_id,
    created_date,
    tenant_environment,
    tenant_name,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.tenant_id,
        src.created_date,
        src.tenant_environment,
        src.tenant_name,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_tenants src;


-- sqlcl_snapshot {"hash":"868e542a270db48bfe67078cbad1fba258c6d2ba","type":"VIEW","name":"VW_GOM_TENANTS","schemaName":"INTERFACE_DATAMART","sxml":""}