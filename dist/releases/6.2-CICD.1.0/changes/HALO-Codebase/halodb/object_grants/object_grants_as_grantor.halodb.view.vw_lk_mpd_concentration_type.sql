-- liquibase formatted sql
-- changeset HALODB:1764246588987 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_concentration_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_concentration_type.sql:null:0f5cbc22c08deb3f43242412271f93640139a381:create

grant delete on halodb.vw_lk_mpd_concentration_type to halo;

grant insert on halodb.vw_lk_mpd_concentration_type to halo;

grant select on halodb.vw_lk_mpd_concentration_type to halo with grant option;

grant select on halodb.vw_lk_mpd_concentration_type to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_concentration_type to halo;

