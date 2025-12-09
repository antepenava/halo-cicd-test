-- liquibase formatted sql
-- changeset HALODB:1764246594455 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_initial_reporter_info_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_initial_reporter_info_delete_log.sql:null:c12df4b79b346238c137e2025fa81604c567acb4:create

grant delete on halodb.vw_mir_initial_reporter_info_delete_log to halo;

grant insert on halodb.vw_mir_initial_reporter_info_delete_log to halo;

grant select on halodb.vw_mir_initial_reporter_info_delete_log to halo with grant option;

grant select on halodb.vw_mir_initial_reporter_info_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_initial_reporter_info_delete_log to halo;

