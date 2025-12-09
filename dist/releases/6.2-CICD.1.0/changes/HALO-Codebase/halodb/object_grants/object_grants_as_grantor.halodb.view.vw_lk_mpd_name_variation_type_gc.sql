-- liquibase formatted sql
-- changeset HALODB:1764246589265 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mpd_name_variation_type_gc.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mpd_name_variation_type_gc.sql:null:455ad6a22c642b8b578a19ab6c90cdf1bbe40e1d:create

grant delete on halodb.vw_lk_mpd_name_variation_type_gc to halo;

grant insert on halodb.vw_lk_mpd_name_variation_type_gc to halo;

grant select on halodb.vw_lk_mpd_name_variation_type_gc to halo with grant option;

grant select on halodb.vw_lk_mpd_name_variation_type_gc to interface_datamart with grant option;

grant update on halodb.vw_lk_mpd_name_variation_type_gc to halo;

