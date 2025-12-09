-- liquibase formatted sql
-- changeset HALODB:1764246587472 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_import_trials.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_import_trials.sql:null:6f6b50c2937150fcef228bf1b5cbdf4fb2359a52:create

grant delete on halodb.vw_import_trials to halo;

grant insert on halodb.vw_import_trials to halo;

grant select on halodb.vw_import_trials to halo with grant option;

grant select on halodb.vw_import_trials to interface_datamart with grant option;

grant update on halodb.vw_import_trials to halo;

