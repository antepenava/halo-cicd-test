-- liquibase formatted sql
-- changeset HALODB:1764246597293 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_pp_ing.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_pp_ing.sql:null:f100c47bac716048ec17301030238eee88dfcdcb:create

grant delete on halodb.vw_mpd_mp_pp_ing to halo;

grant insert on halodb.vw_mpd_mp_pp_ing to halo;

grant select on halodb.vw_mpd_mp_pp_ing to halo with grant option;

grant select on halodb.vw_mpd_mp_pp_ing to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_pp_ing to halo;

