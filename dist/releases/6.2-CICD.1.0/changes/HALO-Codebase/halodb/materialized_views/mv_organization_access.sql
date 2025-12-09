-- liquibase formatted sql
-- changeset HALODB:1764329290058 stripComments:false  logicalFilePath:HALO-Codebase\halodb\materialized_views\mv_organization_access.sql
-- sqlcl_snapshot src/database/halodb/materialized_views/mv_organization_access.sql:null:c2d805088b8046908f68c79cac15c3e620dc9cd6:create

create materialized view halodb.mv_organization_access (
    parent_orgentity_id,
    child_orgentity_id,
    parent_orgentity_revision,
    child_orgentity_revision,
    entity_id
) build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        *
    from
        view_organization_access;

