-- liquibase formatted sql
-- changeset HALO:1764329075498 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_territories.sql
-- sqlcl_snapshot src/database/halo/views/view_territories.sql:null:c2f4ddd0f68ab398c2d7a094796b80f3dd993014:create

create or replace force editionable view halo.view_territories (
    territory,
    territory_id,
    region_id,
    region,
    iso2char,
    iso3char
) as
    select
        lv_charval1 territory,
        lv_numval1  territory_id,
        reg.region_id,
        reg.region,
        lv_charval2,
        lv_charval3
    from
        gom_lv
        left join view_regions reg on reg.region_id = gom_lv.lv_numval2
    where
        gom_lv.lv_refid = 1;

