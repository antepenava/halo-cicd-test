-- liquibase formatted sql
-- changeset HALODB:1764246596293 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_event_queue.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_event_queue.sql:null:668ededc1b39465abf7a5e68df8114a3d96b7cdc:create

grant delete on halodb.vw_mpd_event_queue to halo;

grant insert on halodb.vw_mpd_event_queue to halo;

grant select on halodb.vw_mpd_event_queue to halo with grant option;

grant select on halodb.vw_mpd_event_queue to interface_datamart with grant option;

grant update on halodb.vw_mpd_event_queue to halo;

