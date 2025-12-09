-- liquibase formatted sql
-- changeset HALODB:1764246581362 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_notifications_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_notifications_delete_log.sql:null:7bdfcd54fca3c14de57d67df1ae2925b57932b96:create

grant delete on halodb.vw_gom_notifications_delete_log to halo;

grant insert on halodb.vw_gom_notifications_delete_log to halo;

grant select on halodb.vw_gom_notifications_delete_log to halo with grant option;

grant select on halodb.vw_gom_notifications_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_notifications_delete_log to halo;

