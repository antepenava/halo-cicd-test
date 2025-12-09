-- liquibase formatted sql
-- changeset HALODB:1764246598540 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_st_admin_route_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_st_admin_route_delete_log.sql:null:455d314a21533532abbc42cae9fb0c05c939b0bb:create

grant delete on halodb.vw_mpd_st_admin_route_delete_log to halo;

grant insert on halodb.vw_mpd_st_admin_route_delete_log to halo;

grant select on halodb.vw_mpd_st_admin_route_delete_log to halo with grant option;

grant select on halodb.vw_mpd_st_admin_route_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_st_admin_route_delete_log to halo;

