-- liquibase formatted sql
-- changeset HALODB:1764246600929 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_trend_batch_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_trend_batch_delete_log.sql:null:ad22b76e4a7f5b81c65a560545bdb9b204156f7f:create

grant delete on halodb.vw_trend_batch_delete_log to halo;

grant insert on halodb.vw_trend_batch_delete_log to halo;

grant select on halodb.vw_trend_batch_delete_log to halo with grant option;

grant select on halodb.vw_trend_batch_delete_log to interface_datamart with grant option;

grant update on halodb.vw_trend_batch_delete_log to halo;

