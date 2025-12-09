-- liquibase formatted sql
-- changeset HALODB:1764246597839 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_pi_link_device.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_pi_link_device.sql:null:ea60d83e6b7a3b8b2d7e4d62fe7cf9bf5631388d:create

grant delete on halodb.vw_mpd_pi_link_device to halo;

grant insert on halodb.vw_mpd_pi_link_device to halo;

grant select on halodb.vw_mpd_pi_link_device to halo with grant option;

grant select on halodb.vw_mpd_pi_link_device to interface_datamart with grant option;

grant update on halodb.vw_mpd_pi_link_device to halo;

