-- liquibase formatted sql
-- changeset HALODB:1764246597376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_pp_phpid.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_pp_phpid.sql:null:4148e97ecaa7fd55b990230628196ffe750c619e:create

grant delete on halodb.vw_mpd_mp_pp_phpid to halo;

grant insert on halodb.vw_mpd_mp_pp_phpid to halo;

grant select on halodb.vw_mpd_mp_pp_phpid to halo with grant option;

grant select on halodb.vw_mpd_mp_pp_phpid to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_pp_phpid to halo;

