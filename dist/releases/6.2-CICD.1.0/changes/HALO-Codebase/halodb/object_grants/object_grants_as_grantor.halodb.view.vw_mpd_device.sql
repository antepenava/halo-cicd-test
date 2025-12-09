-- liquibase formatted sql
-- changeset HALODB:1764246596026 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_device.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_device.sql:null:b6fbc2ad909cce37b7c683ebd59c38e3cb6d3388:create

grant delete on halodb.vw_mpd_device to halo;

grant insert on halodb.vw_mpd_device to halo;

grant select on halodb.vw_mpd_device to halo with grant option;

grant select on halodb.vw_mpd_device to interface_datamart with grant option;

grant update on halodb.vw_mpd_device to halo;

