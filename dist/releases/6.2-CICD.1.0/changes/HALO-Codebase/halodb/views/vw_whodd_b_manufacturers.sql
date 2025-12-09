-- liquibase formatted sql
-- changeset HALODB:1764329943397 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_b_manufacturers.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_b_manufacturers.sql:null:8aa71b1d77bc4027dab077095ccd173d3d000845:create

create or replace force editionable view halodb.vw_whodd_b_manufacturers (
    whodd_b_manufacturers_id,
    whodd_b_version_id,
    company_code,
    name,
    country_code,
    language_code,
    last_modified_date
) as
    select
        src.whodd_b_manufacturers_id,
        src.whodd_b_version_id,
        src.company_code,
        src.name,
        src.country_code,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_b_manufacturers src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

