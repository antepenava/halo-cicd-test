-- liquibase formatted sql
-- changeset HALODB:1764246598503 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_st_admin_route.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_st_admin_route.sql:null:c02f72f4f468aa1385e65601fe909d52f5462ced:create

grant delete on halodb.vw_mpd_st_admin_route to halo;

grant insert on halodb.vw_mpd_st_admin_route to halo;

grant select on halodb.vw_mpd_st_admin_route to halo with grant option;

grant select on halodb.vw_mpd_st_admin_route to interface_datamart with grant option;

grant update on halodb.vw_mpd_st_admin_route to halo;

