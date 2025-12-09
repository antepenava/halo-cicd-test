-- liquibase formatted sql
-- changeset HALODB:1764246581956 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_child_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_child_temp_audit.sql:null:585c56a0b18b30ccf280e1c8e8d61311a69667d8:create

grant delete on halodb.vw_gom_process_child_temp_audit to halo;

grant insert on halodb.vw_gom_process_child_temp_audit to halo;

grant select on halodb.vw_gom_process_child_temp_audit to halo with grant option;

grant select on halodb.vw_gom_process_child_temp_audit to interface_datamart with grant option;

grant update on halodb.vw_gom_process_child_temp_audit to halo;

