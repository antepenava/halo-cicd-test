-- liquibase formatted sql
-- changeset HALO:1764329073194 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_regions.sql
-- sqlcl_snapshot src/database/halo/views/view_regions.sql:null:af623d0b3922c1e4bce549442a29feaf8ae1619a:create

create or replace force editionable view halo.view_regions (
    region,
    region_id
) as
    select
        lv_charval1 region,
        lv_numval1  region_id
    from
        gom_lv
    where
        lv_refid = 3;

