-- liquibase formatted sql
-- changeset HALODB:1764329908073 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_ucum_units.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_ucum_units.sql:null:b3c503cc093871f52ad508f79a86367f94447a73:create

create or replace force editionable view halodb.vw_gom_ucum_units (
    display,
    code,
    dose_unit,
    strength_unit,
    labtest_unit
) as
    select
        lv_charval2 as display,
        lv_charval1 as code,
        lv_numval4  as dose_unit,
        lv_numval2  as strength_unit,
        lv_numval3  as labtest_unit
    from
        vw_gom_lv lk
    where
        lk.lv_refid = 513;

