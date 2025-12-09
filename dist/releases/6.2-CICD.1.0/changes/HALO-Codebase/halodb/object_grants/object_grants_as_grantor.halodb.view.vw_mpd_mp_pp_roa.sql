-- liquibase formatted sql
-- changeset HALODB:1764246597463 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_pp_roa.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_pp_roa.sql:null:0a38a9c443d0365a1634a4a16d7b20cc37c67690:create

grant delete on halodb.vw_mpd_mp_pp_roa to halo;

grant insert on halodb.vw_mpd_mp_pp_roa to halo;

grant select on halodb.vw_mpd_mp_pp_roa to halo with grant option;

grant select on halodb.vw_mpd_mp_pp_roa to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_pp_roa to halo;

