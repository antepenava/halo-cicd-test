-- liquibase formatted sql
-- changeset HALODB:1764246596376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_message_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_message_delete_log.sql:null:a735fa70fddba2d7036a60e080fba5066d3fdf3a:create

grant delete on halodb.vw_mpd_message_delete_log to halo;

grant insert on halodb.vw_mpd_message_delete_log to halo;

grant select on halodb.vw_mpd_message_delete_log to halo with grant option;

grant select on halodb.vw_mpd_message_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_message_delete_log to halo;

