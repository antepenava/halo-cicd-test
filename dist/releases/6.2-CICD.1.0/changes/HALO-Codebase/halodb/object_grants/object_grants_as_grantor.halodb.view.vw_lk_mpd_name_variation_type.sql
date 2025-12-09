-- liquibase formatted sql
-- changeset HALODB:1764246589227 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_name_variation_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_name_variation_type.sql:null:67c0c5e3228bb2fe9a265cd762071132696a874d:create

grant delete on halodb.vw_lk_mpd_name_variation_type to halo;

grant insert on halodb.vw_lk_mpd_name_variation_type to halo;

grant select on halodb.vw_lk_mpd_name_variation_type to halo with grant option;

grant select on halodb.vw_lk_mpd_name_variation_type to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_name_variation_type to halo;

