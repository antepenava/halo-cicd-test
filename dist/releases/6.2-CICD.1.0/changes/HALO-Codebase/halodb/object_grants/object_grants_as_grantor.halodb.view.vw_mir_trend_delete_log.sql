-- liquibase formatted sql
-- changeset HALODB:1764246595975 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_trend_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_trend_delete_log.sql:null:9ef3c5c3c4bc7937e14a0ac4e75f4ea61c29a894:create

grant delete on halodb.vw_mir_trend_delete_log to halo;

grant insert on halodb.vw_mir_trend_delete_log to halo;

grant select on halodb.vw_mir_trend_delete_log to halo with grant option;

grant select on halodb.vw_mir_trend_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_trend_delete_log to halo;

