-- liquibase formatted sql
-- changeset HALODB:1764246597871 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_pi_link_device_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_pi_link_device_delete_log.sql:null:c7ce278f2c2b247154cf73c9f1f0015fe572dfed:create

grant delete on halodb.vw_mpd_pi_link_device_delete_log to halo;

grant insert on halodb.vw_mpd_pi_link_device_delete_log to halo;

grant select on halodb.vw_mpd_pi_link_device_delete_log to halo with grant option;

grant select on halodb.vw_mpd_pi_link_device_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_pi_link_device_delete_log to halo;

