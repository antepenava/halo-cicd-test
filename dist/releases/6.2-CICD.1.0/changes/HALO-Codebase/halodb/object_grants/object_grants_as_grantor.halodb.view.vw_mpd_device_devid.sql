-- liquibase formatted sql
-- changeset HALODB:1764246596212 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_device_devid.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_device_devid.sql:null:fd46a67592d13073aadffd550b30cd7d025148ff:create

grant delete on halodb.vw_mpd_device_devid to halo;

grant insert on halodb.vw_mpd_device_devid to halo;

grant select on halodb.vw_mpd_device_devid to halo with grant option;

grant select on halodb.vw_mpd_device_devid to interface_datamart with grant option;

grant update on halodb.vw_mpd_device_devid to halo;

