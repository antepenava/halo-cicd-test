-- liquibase formatted sql
-- changeset HALODB:1764246574196 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_audit_clob.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_audit_clob.sql:null:d85077d8d59f04fae9cb1b416e2ac61f32f9837a:create

grant delete on halodb.vw_gom_audit_clob to halo;

grant insert on halodb.vw_gom_audit_clob to halo;

grant select on halodb.vw_gom_audit_clob to halo with grant option;

grant select on halodb.vw_gom_audit_clob to interface_datamart with grant option;

grant update on halodb.vw_gom_audit_clob to halo;

