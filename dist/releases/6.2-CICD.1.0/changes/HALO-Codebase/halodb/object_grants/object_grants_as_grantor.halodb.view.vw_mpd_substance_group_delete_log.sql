-- liquibase formatted sql
-- changeset HALODB:1764246598933 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_substance_group_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_substance_group_delete_log.sql:null:ad5984866081ec57005453120da124e79f21267d:create

grant delete on halodb.vw_mpd_substance_group_delete_log to halo;

grant insert on halodb.vw_mpd_substance_group_delete_log to halo;

grant select on halodb.vw_mpd_substance_group_delete_log to halo with grant option;

grant select on halodb.vw_mpd_substance_group_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_substance_group_delete_log to halo;

