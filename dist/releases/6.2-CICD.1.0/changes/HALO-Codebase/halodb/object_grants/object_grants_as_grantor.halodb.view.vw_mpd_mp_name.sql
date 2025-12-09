-- liquibase formatted sql
-- changeset HALODB:1764246597033 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_name.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_name.sql:null:4f740869ca3ed55f12912f59d487881c402cddd6:create

grant delete on halodb.vw_mpd_mp_name to halo;

grant insert on halodb.vw_mpd_mp_name to halo;

grant select on halodb.vw_mpd_mp_name to halo with grant option;

grant select on halodb.vw_mpd_mp_name to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_name to halo;

