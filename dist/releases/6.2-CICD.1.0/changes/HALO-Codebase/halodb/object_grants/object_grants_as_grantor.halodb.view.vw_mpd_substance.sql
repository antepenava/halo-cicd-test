-- liquibase formatted sql
-- changeset HALODB:1764246598842 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_substance.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_substance.sql:null:9840eece9b14c74d036af8b608a360802e0e82f8:create

grant delete on halodb.vw_mpd_substance to halo;

grant insert on halodb.vw_mpd_substance to halo;

grant select on halodb.vw_mpd_substance to halo with grant option;

grant select on halodb.vw_mpd_substance to interface_datamart with grant option;

grant update on halodb.vw_mpd_substance to halo;

