-- liquibase formatted sql
-- changeset HALODB:1764246598258 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_sp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_sp_delete_log.sql:null:0dc9402d85e459638c27a686c7c6a0982ddcc3f6:create

grant delete on halodb.vw_mpd_sp_delete_log to halo;

grant insert on halodb.vw_mpd_sp_delete_log to halo;

grant select on halodb.vw_mpd_sp_delete_log to halo with grant option;

grant select on halodb.vw_mpd_sp_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_sp_delete_log to halo;

