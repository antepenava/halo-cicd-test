-- liquibase formatted sql
-- changeset HALO:1764329082057 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_sub_name_type_to_pi_nvt.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_sub_name_type_to_pi_nvt.sql:null:c95c1fede3728b6ea72b812cc61264c10f3e7c10:create

create or replace force editionable view halo.vw_lk_mpd_sub_name_type_to_pi_nvt (
    pk,
    substance_nvt_id,
    substance_name_type_id,
    pi_name_variation_type_id,
    description
) as
    select
        lv_numval1  pk,
        lv_numval2  substance_nvt_id,
        lv_numval3  substance_name_type_id,
        lv_numval4  pi_name_variation_type_id,
        lv_charval1 description
    from
        halo.gom_lv lk
    where
            lk.lv_refid = 100572
        and lk.entity_id = 1;

