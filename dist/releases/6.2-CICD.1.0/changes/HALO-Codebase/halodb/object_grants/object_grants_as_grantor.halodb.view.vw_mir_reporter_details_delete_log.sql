-- liquibase formatted sql
-- changeset HALODB:1764246595590 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_reporter_details_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_reporter_details_delete_log.sql:null:4297933358946335d728cacd1449c268dd3d25fc:create

grant delete on halodb.vw_mir_reporter_details_delete_log to halo;

grant insert on halodb.vw_mir_reporter_details_delete_log to halo;

grant select on halodb.vw_mir_reporter_details_delete_log to halo with grant option;

grant select on halodb.vw_mir_reporter_details_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_reporter_details_delete_log to halo;

