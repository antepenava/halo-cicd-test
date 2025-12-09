-- liquibase formatted sql
-- changeset HALODB:1764246585384 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_halo_audit_rev_only.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_halo_audit_rev_only.sql:null:1e08b97c45d7621d9dcc85f780fabe8605cb37b5:create

grant delete on halodb.vw_halo_audit_rev_only to halo;

grant insert on halodb.vw_halo_audit_rev_only to halo;

grant select on halodb.vw_halo_audit_rev_only to halo with grant option;

grant select on halodb.vw_halo_audit_rev_only to interface_datamart with grant option;

grant update on halodb.vw_halo_audit_rev_only to halo;

