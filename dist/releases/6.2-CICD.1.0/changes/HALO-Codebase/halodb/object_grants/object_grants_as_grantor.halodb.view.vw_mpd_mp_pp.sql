-- liquibase formatted sql
-- changeset HALODB:1764246597200 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_pp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_pp.sql:null:c7a69ed7123f473bc770d322000b9fd7e73c0522:create

grant delete on halodb.vw_mpd_mp_pp to halo;

grant insert on halodb.vw_mpd_mp_pp to halo;

grant select on halodb.vw_mpd_mp_pp to halo with grant option;

grant select on halodb.vw_mpd_mp_pp to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_pp to halo;

