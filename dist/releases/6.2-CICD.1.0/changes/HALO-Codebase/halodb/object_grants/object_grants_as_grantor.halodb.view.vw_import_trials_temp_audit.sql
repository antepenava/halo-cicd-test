-- liquibase formatted sql
-- changeset HALODB:1764246587505 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_import_trials_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_import_trials_temp_audit.sql:null:6c122040a67985978ba5ce774d7f02c867b1a9af:create

grant delete on halodb.vw_import_trials_temp_audit to halo;

grant insert on halodb.vw_import_trials_temp_audit to halo;

grant select on halodb.vw_import_trials_temp_audit to halo with grant option;

grant select on halodb.vw_import_trials_temp_audit to interface_datamart with grant option;

grant update on halodb.vw_import_trials_temp_audit to halo;

