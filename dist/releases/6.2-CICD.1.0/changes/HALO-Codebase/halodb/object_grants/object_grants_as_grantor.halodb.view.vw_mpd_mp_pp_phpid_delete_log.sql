-- liquibase formatted sql
-- changeset HALODB:1764246597419 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_pp_phpid_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_pp_phpid_delete_log.sql:null:c539462d7aa70b346b8f244ef8b86aab5a1bfcbd:create

grant delete on halodb.vw_mpd_mp_pp_phpid_delete_log to halo;

grant insert on halodb.vw_mpd_mp_pp_phpid_delete_log to halo;

grant select on halodb.vw_mpd_mp_pp_phpid_delete_log to halo with grant option;

grant select on halodb.vw_mpd_mp_pp_phpid_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_pp_phpid_delete_log to halo;

