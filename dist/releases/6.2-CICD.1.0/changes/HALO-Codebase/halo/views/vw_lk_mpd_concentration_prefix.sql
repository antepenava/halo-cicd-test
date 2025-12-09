-- liquibase formatted sql
-- changeset HALO:1764329081355 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_concentration_prefix.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_concentration_prefix.sql:null:1ba9fdebdd1646ed7f5e0eaa7eeaa2352ab5c467:create

create or replace force editionable view halo.vw_lk_mpd_concentration_prefix (
    lk_mpd_concentration_prefix_id,
    lk_mpd_concentration_prefix_code,
    lk_mpd_concentration_prefix_name
) as
    select
        lv_numval1  lk_mpd_concentration_prefix_id,
        lv_charval2 lk_mpd_concentration_prefix_code,
        lv_charval1 lk_mpd_concentration_prefix_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100588;

