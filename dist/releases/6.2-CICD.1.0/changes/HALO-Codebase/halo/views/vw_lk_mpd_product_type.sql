-- liquibase formatted sql
-- changeset HALO:1764329081870 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_mpd_product_type.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_mpd_product_type.sql:null:ae8775c1f1d4298952de6f371434779cbb278162:create

create or replace force editionable view halo.vw_lk_mpd_product_type (
    lk_mpd_product_type_id,
    lk_mpd_product_type_coding_group,
    lk_mpd_product_type_code,
    lk_mpd_product_type_name
) as
    select
        lv_numval1  lk_mpd_product_type_id,
        lv_numval2  lk_mpd_product_type_coding_group,
        lv_charval2 lk_mpd_product_type_code,
        lv_charval1 lk_mpd_product_type_name
    from
        halo.gom_lv lk
    where
        lk.lv_refid = 100583;

