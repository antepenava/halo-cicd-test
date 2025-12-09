-- liquibase formatted sql
-- changeset HALO:1764329081993 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_sub_name_type.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_sub_name_type.sql:null:e03da6f64378433f2c48bb5c119ed56f989c986e:create

create or replace force editionable view halo.vw_lk_mpd_sub_name_type (
    lk_mpd_sub_name_type_id,
    lk_mpd_sub_name_type_code,
    lk_mpd_sub_name_type_name
) as
    select
        lv_numval1  lk_mpd_sub_name_type_id,
        lv_charval2 lk_mpd_sub_name_type_code,
        lv_charval1 lk_mpd_sub_name_type_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100586;

