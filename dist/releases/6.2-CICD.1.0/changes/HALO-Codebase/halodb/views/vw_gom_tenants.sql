-- liquibase formatted sql
-- changeset HALODB:1764329907898 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_tenants.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_tenants.sql:null:ca6d5564982efde74adb6cce56f1b5f667237fc9:create

create or replace force editionable view halodb.vw_gom_tenants (
    id,
    tenant_environment,
    tenant_id,
    tenant_name,
    created_date,
    last_modified_date,
    entity_id
) as
    select
        id,
        tenant_environment,
        tenant_id,
        tenant_name,
        created_date,
        last_modified_date,
        entity_id
    from
        halodb.gom_tenants src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

