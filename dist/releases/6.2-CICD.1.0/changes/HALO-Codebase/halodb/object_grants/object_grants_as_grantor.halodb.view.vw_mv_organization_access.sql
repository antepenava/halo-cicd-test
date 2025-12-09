-- liquibase formatted sql
-- changeset HALODB:1764246599368 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mv_organization_access.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mv_organization_access.sql:null:13d0d1a63c4f34c338cb2e5b88b084b857c47dae:create

grant delete on halodb.vw_mv_organization_access to halo;

grant insert on halodb.vw_mv_organization_access to halo;

grant select on halodb.vw_mv_organization_access to halo with grant option;

grant select on halodb.vw_mv_organization_access to interface_datamart with grant option;

grant update on halodb.vw_mv_organization_access to halo;

