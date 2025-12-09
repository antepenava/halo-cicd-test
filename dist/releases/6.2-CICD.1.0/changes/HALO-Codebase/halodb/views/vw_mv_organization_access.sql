-- liquibase formatted sql
-- changeset HALODB:1764329938376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mv_organization_access.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mv_organization_access.sql:null:731ba034a454abd872ea531eea949a5391f49921:create

create or replace force editionable view halodb.vw_mv_organization_access (
    parent_orgentity_id,
    child_orgentity_id,
    parent_orgentity_revision,
    child_orgentity_revision
) as
    select
        src.parent_orgentity_id,
        src.child_orgentity_id,
        src.parent_orgentity_revision,
        src.child_orgentity_revision
    from
        halodb.mv_organization_access src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

