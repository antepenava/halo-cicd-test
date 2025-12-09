-- liquibase formatted sql
-- changeset HALODB:1764246598471 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_sp_link_pi_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_sp_link_pi_delete_log.sql:null:9a2a4e2f554c64600e2451d9cf181b32f902367f:create

grant delete on halodb.vw_mpd_sp_link_pi_delete_log to halo;

grant insert on halodb.vw_mpd_sp_link_pi_delete_log to halo;

grant select on halodb.vw_mpd_sp_link_pi_delete_log to halo with grant option;

grant select on halodb.vw_mpd_sp_link_pi_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_sp_link_pi_delete_log to halo;

