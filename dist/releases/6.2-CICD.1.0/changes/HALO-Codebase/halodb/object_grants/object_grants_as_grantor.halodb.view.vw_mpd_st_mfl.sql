-- liquibase formatted sql
-- changeset HALODB:1764246598636 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_st_mfl.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_st_mfl.sql:null:c4a1a4200991405440ec052c6231eb445dedbf4d:create

grant delete on halodb.vw_mpd_st_mfl to halo;

grant insert on halodb.vw_mpd_st_mfl to halo;

grant select on halodb.vw_mpd_st_mfl to halo with grant option;

grant select on halodb.vw_mpd_st_mfl to interface_datamart with grant option;

grant update on halodb.vw_mpd_st_mfl to halo;

