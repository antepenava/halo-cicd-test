-- liquibase formatted sql
-- changeset HALODB:1764329938309 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mv_gom_page34_eu_licences.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mv_gom_page34_eu_licences.sql:null:a73d9401f64491e80428e68e8543da6b3f4a290c:create

create or replace force editionable view halodb.vw_mv_gom_page34_eu_licences (
    productfamily_id,
    license_no,
    regions,
    child_id
) as
    select
        src.productfamily_id,
        src.license_no,
        src.regions,
        src.child_id
    from
        halodb.mv_gom_page34_eu_licences src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

