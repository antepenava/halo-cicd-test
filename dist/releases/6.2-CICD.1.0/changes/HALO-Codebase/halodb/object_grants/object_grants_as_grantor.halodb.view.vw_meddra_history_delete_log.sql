-- liquibase formatted sql
-- changeset HALODB:1764246590612 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_history_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_history_delete_log.sql:null:2cb7e236ffd29109e40290e2a6e9640675a5f555:create

grant delete on halodb.vw_meddra_history_delete_log to halo;

grant insert on halodb.vw_meddra_history_delete_log to halo;

grant select on halodb.vw_meddra_history_delete_log to halo with grant option;

grant select on halodb.vw_meddra_history_delete_log to interface_datamart with grant option;

grant update on halodb.vw_meddra_history_delete_log to halo;

