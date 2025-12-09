-- liquibase formatted sql
-- changeset HALO:1764329081289 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_concentration.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_concentration.sql:null:314cd4a53380bf57da97729662ef1b1e8bc68f29:create

create or replace force editionable view halo.vw_lk_mpd_concentration (
    mpd_concentration_id,
    mpd_concentration_code,
    mpd_concentration_name
) as
    select
        lv_numval1  mpd_concentration_id,
        lv_charval2 mpd_concentration_code,
        lv_charval1 mpd_concentration_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100578;

