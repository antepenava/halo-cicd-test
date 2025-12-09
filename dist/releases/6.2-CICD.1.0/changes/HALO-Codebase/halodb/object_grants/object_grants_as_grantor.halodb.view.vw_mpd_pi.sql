-- liquibase formatted sql
-- changeset HALODB:1764325023111 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_pi.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_pi.sql:null:3e317f399e834269e4b66270997096967d77eaa4:create

grant delete on halodb.vw_mpd_pi to halo;

grant insert on halodb.vw_mpd_pi to halo;

grant select on halodb.vw_mpd_pi to halo with grant option;

grant select on halodb.vw_mpd_pi to interface_datamart with grant option;

-- grant select on halodb.vw_mpd_pi to utplsql3;

grant update on halodb.vw_mpd_pi to halo;

