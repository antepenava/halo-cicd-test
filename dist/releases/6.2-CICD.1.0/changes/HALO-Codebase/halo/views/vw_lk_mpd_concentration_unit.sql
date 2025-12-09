-- liquibase formatted sql
-- changeset HALO:1764329081479 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_concentration_unit.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_concentration_unit.sql:null:9256b1f520bd3b8c6e1bfc396390ab115dbbaf2a:create

create or replace force editionable view halo.vw_lk_mpd_concentration_unit (
    lk_mpd_concentration_unit_id,
    lk_mpd_concentration_unit_code,
    lk_mpd_concentration_unit_symbol,
    lk_mpd_concentration_unit_name
) as
    select
        lv_numval1  lk_mpd_concentration_unit_id,
        lv_charval2 lk_mpd_concentration_unit_code,
        lv_charval1 lk_mpd_concentration_unit_symbol,
        lv_charval3 lk_mpd_concentration_unit_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 513;

