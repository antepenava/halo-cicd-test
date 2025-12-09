-- liquibase formatted sql
-- changeset HALODB:1764246595785 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_similar_incidents_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_similar_incidents_delete_log.sql:null:3b342b0a289d3a48592454628d1032211972bda8:create

grant delete on halodb.vw_mir_similar_incidents_delete_log to halo;

grant insert on halodb.vw_mir_similar_incidents_delete_log to halo;

grant select on halodb.vw_mir_similar_incidents_delete_log to halo with grant option;

grant select on halodb.vw_mir_similar_incidents_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_similar_incidents_delete_log to halo;

