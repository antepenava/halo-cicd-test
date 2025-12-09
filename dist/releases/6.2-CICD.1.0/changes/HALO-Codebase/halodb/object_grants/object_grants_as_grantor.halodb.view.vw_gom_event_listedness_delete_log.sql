-- liquibase formatted sql
-- changeset HALODB:1764246579475 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_event_listedness_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_event_listedness_delete_log.sql:null:5b5f535d6b2642fb49f4a6a2d7d0eb98a3324e57:create

grant delete on halodb.vw_gom_event_listedness_delete_log to halo;

grant insert on halodb.vw_gom_event_listedness_delete_log to halo;

grant select on halodb.vw_gom_event_listedness_delete_log to halo with grant option;

grant select on halodb.vw_gom_event_listedness_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_event_listedness_delete_log to halo;

