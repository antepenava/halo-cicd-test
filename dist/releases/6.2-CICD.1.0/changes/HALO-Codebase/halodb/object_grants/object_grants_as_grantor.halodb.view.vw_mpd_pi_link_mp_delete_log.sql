-- liquibase formatted sql
-- changeset HALODB:1764246597937 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_pi_link_mp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_pi_link_mp_delete_log.sql:null:170cb9866d9b209ec47115b0c3ca50275441cc2a:create

grant delete on halodb.vw_mpd_pi_link_mp_delete_log to halo;

grant insert on halodb.vw_mpd_pi_link_mp_delete_log to halo;

grant select on halodb.vw_mpd_pi_link_mp_delete_log to halo with grant option;

grant select on halodb.vw_mpd_pi_link_mp_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_pi_link_mp_delete_log to halo;

