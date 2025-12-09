-- liquibase formatted sql
-- changeset HALODB:1764246598328 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_sp_ing_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_sp_ing_delete_log.sql:null:47fafb06459a9491d7b99b620222edd5843b7696:create

grant delete on halodb.vw_mpd_sp_ing_delete_log to halo;

grant insert on halodb.vw_mpd_sp_ing_delete_log to halo;

grant select on halodb.vw_mpd_sp_ing_delete_log to halo with grant option;

grant select on halodb.vw_mpd_sp_ing_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_sp_ing_delete_log to halo;

