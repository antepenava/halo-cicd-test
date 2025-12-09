-- liquibase formatted sql
-- changeset HALODB:1764246596070 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_device_batch.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_device_batch.sql:null:669e1279eef04d4936a45b18c1071527aa1b106b:create

grant delete on halodb.vw_mpd_device_batch to halo;

grant insert on halodb.vw_mpd_device_batch to halo;

grant select on halodb.vw_mpd_device_batch to halo with grant option;

grant select on halodb.vw_mpd_device_batch to interface_datamart with grant option;

grant update on halodb.vw_mpd_device_batch to halo;

