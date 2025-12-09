-- liquibase formatted sql
-- changeset HALODB:1764246572585 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.view_organization_access.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.view_organization_access.sql:null:7e8cfb2bc4e70ebcfd86d5aa48350c0c7ac15fd8:create

grant delete on halodb.view_organization_access to halo;

grant insert on halodb.view_organization_access to halo;

grant select on halodb.view_organization_access to halo;

grant select on halodb.view_organization_access to interface_datamart with grant option;

grant update on halodb.view_organization_access to halo;

