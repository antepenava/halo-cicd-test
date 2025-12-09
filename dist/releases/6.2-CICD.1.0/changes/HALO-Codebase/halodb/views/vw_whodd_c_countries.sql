-- liquibase formatted sql
-- changeset HALODB:1764329943882 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_countries.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_countries.sql:null:d15fb0c1282587c506de026f23dec60c930f61e9:create

create or replace force editionable view halodb.vw_whodd_c_countries (
    whodd_c_countries_id,
    whodd_c_version_id,
    country_code,
    country_name,
    language_code,
    last_modified_date
) as
    select
        src.whodd_c_countries_id,
        src.whodd_c_version_id,
        src.country_code,
        src.country_name,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_c_countries src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

