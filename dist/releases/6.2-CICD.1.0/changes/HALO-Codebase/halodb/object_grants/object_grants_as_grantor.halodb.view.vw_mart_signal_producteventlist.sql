-- liquibase formatted sql
-- changeset HALODB:1764246590215 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mart_signal_producteventlist.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mart_signal_producteventlist.sql:null:a02fbd92606734e2ef4b0ee920092a9acd96289f:create

grant delete on halodb.vw_mart_signal_producteventlist to halo;

grant insert on halodb.vw_mart_signal_producteventlist to halo;

grant select on halodb.vw_mart_signal_producteventlist to halo with grant option;

grant select on halodb.vw_mart_signal_producteventlist to interface_datamart with grant option;

grant update on halodb.vw_mart_signal_producteventlist to halo;

