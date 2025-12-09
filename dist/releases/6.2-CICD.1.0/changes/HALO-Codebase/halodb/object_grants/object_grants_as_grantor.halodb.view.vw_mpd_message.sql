-- liquibase formatted sql
-- changeset HALODB:1764246596332 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_message.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_message.sql:null:9496e737de886dfb78856e3ddcf676305ed24bfa:create

grant delete on halodb.vw_mpd_message to halo;

grant insert on halodb.vw_mpd_message to halo;

grant select on halodb.vw_mpd_message to halo with grant option;

grant select on halodb.vw_mpd_message to interface_datamart with grant option;

grant update on halodb.vw_mpd_message to halo;

