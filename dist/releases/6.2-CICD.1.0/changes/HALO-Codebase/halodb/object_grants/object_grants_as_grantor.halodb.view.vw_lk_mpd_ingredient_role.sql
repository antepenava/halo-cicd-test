-- liquibase formatted sql
-- changeset HALODB:1764246589143 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_ingredient_role.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_ingredient_role.sql:null:20f8711e74a489627250441b66d7b226831e136f:create

grant delete on halodb.vw_lk_mpd_ingredient_role to halo;

grant insert on halodb.vw_lk_mpd_ingredient_role to halo;

grant select on halodb.vw_lk_mpd_ingredient_role to halo with grant option;

grant select on halodb.vw_lk_mpd_ingredient_role to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_ingredient_role to halo;

