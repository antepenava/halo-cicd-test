-- liquibase formatted sql
-- changeset HALODB:1764246598220 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_sp.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_sp.sql:null:24e075e1b9b5df8327ef15e72370db99f49adb42:create

grant delete on halodb.vw_mpd_sp to halo;

grant insert on halodb.vw_mpd_sp to halo;

grant select on halodb.vw_mpd_sp to halo with grant option;

grant select on halodb.vw_mpd_sp to interface_datamart with grant option;

grant update on halodb.vw_mpd_sp to halo;

