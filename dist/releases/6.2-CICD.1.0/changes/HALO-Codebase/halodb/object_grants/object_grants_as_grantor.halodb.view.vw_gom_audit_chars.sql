-- liquibase formatted sql
-- changeset HALODB:1764246574154 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_audit_chars.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_audit_chars.sql:null:28f9992df0116ee7b085fd470b980867d33be427:create

grant delete on halodb.vw_gom_audit_chars to halo;

grant insert on halodb.vw_gom_audit_chars to halo;

grant select on halodb.vw_gom_audit_chars to halo with grant option;

grant select on halodb.vw_gom_audit_chars to interface_datamart with grant option;

grant update on halodb.vw_gom_audit_chars to halo;

