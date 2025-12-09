-- liquibase formatted sql
-- changeset HALODB:1764246597740 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_pi_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_pi_delete_log.sql:null:b7e13e50d49554d69f5c68b6bfca945f1b7e2773:create

grant delete on halodb.vw_mpd_pi_delete_log to halo;

grant insert on halodb.vw_mpd_pi_delete_log to halo;

grant select on halodb.vw_mpd_pi_delete_log to halo with grant option;

grant select on halodb.vw_mpd_pi_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_pi_delete_log to halo;

