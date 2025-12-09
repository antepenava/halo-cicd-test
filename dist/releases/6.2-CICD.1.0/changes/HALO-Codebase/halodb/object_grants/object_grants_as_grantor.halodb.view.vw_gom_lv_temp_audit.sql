-- liquibase formatted sql
-- changeset HALODB:1764246580791 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_lv_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_lv_temp_audit.sql:null:fc8c335a7fa01bd426443aa37e164d72a9f05a1c:create

grant delete on halodb.vw_gom_lv_temp_audit to halo;

grant insert on halodb.vw_gom_lv_temp_audit to halo;

grant select on halodb.vw_gom_lv_temp_audit to halo with grant option;

grant select on halodb.vw_gom_lv_temp_audit to interface_datamart with grant option;

grant update on halodb.vw_gom_lv_temp_audit to halo;

