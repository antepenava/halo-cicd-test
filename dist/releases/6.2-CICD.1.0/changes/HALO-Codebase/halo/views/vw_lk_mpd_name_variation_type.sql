-- liquibase formatted sql
-- changeset HALO:1764329081795 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_name_variation_type.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_name_variation_type.sql:null:c65319243b188894512988f86c20d61cf11923f8:create

create or replace force editionable view halo.vw_lk_mpd_name_variation_type (
    lk_mpd_name_variation_type_id,
    lk_mpd_name_variation_type_generate,
    lk_mpd_name_variation_type_code,
    lk_mpd_name_variation_type_name
) as
    select
        lv_numval1  lk_mpd_name_variation_type_id,
        lv_numval2  lk_mpd_name_variation_type_generate,
        lv_charval2 lk_mpd_name_variation_type_code,
        lv_charval1 lk_mpd_name_variation_type_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100584;

