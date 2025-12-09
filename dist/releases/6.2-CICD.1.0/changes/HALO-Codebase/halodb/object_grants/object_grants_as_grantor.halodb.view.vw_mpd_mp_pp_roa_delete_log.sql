-- liquibase formatted sql
-- changeset HALODB:1764246597506 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_pp_roa_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_pp_roa_delete_log.sql:null:51522086fd9a42f7bbba01e5cdc4a68f10721b5a:create

grant delete on halodb.vw_mpd_mp_pp_roa_delete_log to halo;

grant insert on halodb.vw_mpd_mp_pp_roa_delete_log to halo;

grant select on halodb.vw_mpd_mp_pp_roa_delete_log to halo with grant option;

grant select on halodb.vw_mpd_mp_pp_roa_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_pp_roa_delete_log to halo;

