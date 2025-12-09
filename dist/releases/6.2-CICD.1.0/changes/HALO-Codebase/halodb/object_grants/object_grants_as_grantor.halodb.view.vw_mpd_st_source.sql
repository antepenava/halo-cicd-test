-- liquibase formatted sql
-- changeset HALODB:1764246598777 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_st_source.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_st_source.sql:null:f25154b18e55e3f911adca294ae408fdf829708a:create

grant delete on halodb.vw_mpd_st_source to halo;

grant insert on halodb.vw_mpd_st_source to halo;

grant select on halodb.vw_mpd_st_source to halo with grant option;

grant select on halodb.vw_mpd_st_source to interface_datamart with grant option;

grant update on halodb.vw_mpd_st_source to halo;

