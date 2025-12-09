-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329968510 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_tenants.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_tenants.sql:null:868e542a270db48bfe67078cbad1fba258c6d2ba:create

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

