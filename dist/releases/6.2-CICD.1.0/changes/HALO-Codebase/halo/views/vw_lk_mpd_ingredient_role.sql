-- liquibase formatted sql
-- changeset HALO:1764329081667 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_ingredient_role.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_ingredient_role.sql:null:d3f5d2cfb0a24443fff5310f1cd6964d1b106118:create

create or replace force editionable view halo.vw_lk_mpd_ingredient_role (
    lk_mpd_ingredient_role_id,
    lk_mpd_ingredient_role_code,
    lk_mpd_ingredient_role_name
) as
    select
        lv_numval1  lk_mpd_ingredient_role_id,
        lv_charval2 lk_mpd_ingredient_role_code,
        lv_charval1 lk_mpd_ingredient_role_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100576;

