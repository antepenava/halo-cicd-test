-- liquibase formatted sql
-- changeset HALO:1764329081929 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_sub_group_type.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_sub_group_type.sql:null:127f82f43bb3f5cac40500b93b68a5018962e910:create

create or replace force editionable view halo.vw_lk_mpd_sub_group_type (
    lk_mpd_sub_group_type_id,
    lk_mpd_sub_group_type_code,
    lk_mpd_sub_group_type_name
) as
    select
        lv_numval1  lk_mpd_sub_group_type_id,
        lv_charval2 lk_mpd_sub_group_type_code,
        lv_charval1 lk_mpd_sub_group_type_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100585;

