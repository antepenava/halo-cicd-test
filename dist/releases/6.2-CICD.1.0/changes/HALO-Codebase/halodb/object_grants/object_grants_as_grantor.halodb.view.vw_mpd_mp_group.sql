-- liquibase formatted sql
-- changeset HALODB:1764246596708 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_group.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_group.sql:null:86dc9f6e574d62b3779af8e2833279730a2db986:create

grant delete on halodb.vw_mpd_mp_group to halo;

grant insert on halodb.vw_mpd_mp_group to halo;

grant select on halodb.vw_mpd_mp_group to halo with grant option;

grant select on halodb.vw_mpd_mp_group to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_group to halo;

