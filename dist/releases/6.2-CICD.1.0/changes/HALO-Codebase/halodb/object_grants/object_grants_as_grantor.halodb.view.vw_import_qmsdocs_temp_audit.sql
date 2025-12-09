-- liquibase formatted sql
-- changeset HALODB:1764246587442 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_import_qmsdocs_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_import_qmsdocs_temp_audit.sql:null:3129fdb8e1905794501cd33c14a144e539899436:create

grant delete on halodb.vw_import_qmsdocs_temp_audit to halo;

grant insert on halodb.vw_import_qmsdocs_temp_audit to halo;

grant select on halodb.vw_import_qmsdocs_temp_audit to halo with grant option;

grant select on halodb.vw_import_qmsdocs_temp_audit to interface_datamart with grant option;

grant update on halodb.vw_import_qmsdocs_temp_audit to halo;

