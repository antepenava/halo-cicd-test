-- liquibase formatted sql
-- changeset HALODB:1764246596166 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_device_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_device_delete_log.sql:null:1bd56f892e69db711e4dbdb811d0f3c71e4c6dec:create

grant delete on halodb.vw_mpd_device_delete_log to halo;

grant insert on halodb.vw_mpd_device_delete_log to halo;

grant select on halodb.vw_mpd_device_delete_log to halo with grant option;

grant select on halodb.vw_mpd_device_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_device_delete_log to halo;

