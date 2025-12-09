-- liquibase formatted sql
-- changeset HALODB:1764246584030 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_tenants.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_tenants.sql:null:8f84c831e0b5dafd18926d5be0903894adc5f8d2:create

grant delete on halodb.vw_gom_tenants to halo;

grant insert on halodb.vw_gom_tenants to halo;

grant select on halodb.vw_gom_tenants to halo with grant option;

grant select on halodb.vw_gom_tenants to interface_datamart with grant option;

grant update on halodb.vw_gom_tenants to halo;

