-- liquibase formatted sql
-- changeset HALODB:1764246595827 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_similar_incidents_period.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_similar_incidents_period.sql:null:60bd20dece7038df8a24269ff95d5bf06b4ad916:create

grant delete on halodb.vw_mir_similar_incidents_period to halo;

grant insert on halodb.vw_mir_similar_incidents_period to halo;

grant select on halodb.vw_mir_similar_incidents_period to halo with grant option;

grant select on halodb.vw_mir_similar_incidents_period to interface_datamart with grant option;

grant update on halodb.vw_mir_similar_incidents_period to halo;

