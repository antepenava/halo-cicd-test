-- liquibase formatted sql
-- changeset HALODB:1764246597108 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_package.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_package.sql:null:e2ec305afbfd3793573b0ab15ee3e73c4408d5d2:create

grant delete on halodb.vw_mpd_mp_package to halo;

grant insert on halodb.vw_mpd_mp_package to halo;

grant select on halodb.vw_mpd_mp_package to halo with grant option;

grant select on halodb.vw_mpd_mp_package to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_package to halo;

