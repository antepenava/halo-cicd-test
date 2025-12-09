-- liquibase formatted sql
-- changeset HALODB:1764329942511 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_b_countries.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_b_countries.sql:null:77010daae3225242d1901e8c1f8238800c88987a:create

create or replace force editionable view halodb.vw_whodd_b_countries (
    whodd_b_countries_id,
    whodd_b_version_id,
    country_code,
    country_name,
    language_code,
    last_modified_date
) as
    select
        src.whodd_b_countries_id,
        src.whodd_b_version_id,
        src.country_code,
        src.country_name,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_b_countries src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

