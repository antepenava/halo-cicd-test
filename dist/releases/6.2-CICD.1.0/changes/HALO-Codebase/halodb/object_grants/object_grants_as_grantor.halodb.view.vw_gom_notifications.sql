-- liquibase formatted sql
-- changeset HALODB:1764246581316 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_notifications.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_notifications.sql:null:d662b7e07b6cc057569c46a7a31a3cbe80295066:create

grant delete on halodb.vw_gom_notifications to halo;

grant insert on halodb.vw_gom_notifications to halo;

grant select on halodb.vw_gom_notifications to halo with grant option;

grant select on halodb.vw_gom_notifications to interface_datamart with grant option;

grant update on halodb.vw_gom_notifications to halo;

