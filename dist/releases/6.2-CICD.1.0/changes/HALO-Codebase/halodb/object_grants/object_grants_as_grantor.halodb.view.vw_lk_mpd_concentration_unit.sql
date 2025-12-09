-- liquibase formatted sql
-- changeset HALODB:1764246589025 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_concentration_unit.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_concentration_unit.sql:null:f2d84997f342d1992a0cf04da8979c68649526c7:create

grant delete on halodb.vw_lk_mpd_concentration_unit to halo;

grant insert on halodb.vw_lk_mpd_concentration_unit to halo;

grant select on halodb.vw_lk_mpd_concentration_unit to halo with grant option;

grant select on halodb.vw_lk_mpd_concentration_unit to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_concentration_unit to halo;

