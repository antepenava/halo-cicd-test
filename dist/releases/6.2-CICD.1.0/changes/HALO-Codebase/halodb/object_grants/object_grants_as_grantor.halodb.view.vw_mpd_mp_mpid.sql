-- liquibase formatted sql
-- changeset HALODB:1764246596954 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_mpid.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_mpid.sql:null:4c09a0baa38a14a35b8c599448daf97fd8f1c81b:create

grant delete on halodb.vw_mpd_mp_mpid to halo;

grant insert on halodb.vw_mpd_mp_mpid to halo;

grant select on halodb.vw_mpd_mp_mpid to halo with grant option;

grant select on halodb.vw_mpd_mp_mpid to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_mpid to halo;

