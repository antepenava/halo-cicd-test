-- liquibase formatted sql
-- changeset HALO:1764329082125 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_substance_class.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_substance_class.sql:null:c6dae9c84cfbc29653c88a610643d4839dad3034:create

create or replace force editionable view halo.vw_lk_mpd_substance_class (
    lk_mpd_substance_class_id,
    lk_mpd_substance_class_code,
    lk_mpd_substance_class_name
) as
    select
        lv_numval1  lk_mpd_substance_class_id,
        lv_charval2 lk_mpd_substance_class_code,
        lv_charval1 lk_mpd_substance_class_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100575;

