-- liquibase formatted sql
-- changeset HALODB:1764246588716 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_auth_proc.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_auth_proc.sql:null:fa569ede2dcc4b9e73431678ee4436aa485c5e91:create

grant delete on halodb.vw_lk_mpd_auth_proc to halo;

grant insert on halodb.vw_lk_mpd_auth_proc to halo;

grant select on halodb.vw_lk_mpd_auth_proc to halo with grant option;

grant select on halodb.vw_lk_mpd_auth_proc to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_auth_proc to halo;

