-- liquibase formatted sql
-- changeset HALODB:1764246581500 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_orgentities_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_orgentities_temp_audit.sql:null:641c553e5da5144cfafdb2f212b930b39f8230a7:create

grant delete on halodb.vw_gom_orgentities_temp_audit to halo;

grant insert on halodb.vw_gom_orgentities_temp_audit to halo;

grant select on halodb.vw_gom_orgentities_temp_audit to halo with grant option;

grant select on halodb.vw_gom_orgentities_temp_audit to interface_datamart with grant option;

grant update on halodb.vw_gom_orgentities_temp_audit to halo;

