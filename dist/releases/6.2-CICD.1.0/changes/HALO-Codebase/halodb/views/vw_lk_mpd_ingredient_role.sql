-- liquibase formatted sql
-- changeset HALODB:1764329920229 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mpd_ingredient_role.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mpd_ingredient_role.sql:null:7334168f26a9cf107b248cfc0ac199b9177b8497:create

create or replace force editionable view halodb.vw_lk_mpd_ingredient_role (
    lk_mpd_ingredient_role_id,
    lk_mpd_ingredient_role_code,
    lk_mpd_ingredient_role_name,
    last_modified_date
) as
    select
        lk.lv_numval1         as lk_mpd_ingredient_role_id,
        lk.lv_charval2        as lk_mpd_ingredient_role_code,
        lk.lv_charval1        as lk_mpd_ingredient_role_name,
        lk.last_modified_date as last_modified_date
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 100576
        and lk.entity_id = 1;

