-- liquibase formatted sql
-- changeset HALODB:1764246598399 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_sp_link_mp_pp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_sp_link_mp_pp_delete_log.sql:null:473e42f7388a17fd976914a229877ed1416da98c:create

grant delete on halodb.vw_mpd_sp_link_mp_pp_delete_log to halo;

grant insert on halodb.vw_mpd_sp_link_mp_pp_delete_log to halo;

grant select on halodb.vw_mpd_sp_link_mp_pp_delete_log to halo with grant option;

grant select on halodb.vw_mpd_sp_link_mp_pp_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_sp_link_mp_pp_delete_log to halo;

