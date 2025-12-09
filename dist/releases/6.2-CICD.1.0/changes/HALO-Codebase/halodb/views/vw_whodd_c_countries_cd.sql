-- liquibase formatted sql
-- changeset HALODB:1764329943950 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_c_countries_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_c_countries_cd.sql:null:c6526e74c8114a2c7ea8209bd9e8bb525d68e8e9:create

create or replace force editionable view halodb.vw_whodd_c_countries_cd (
    whodd_c_countries_cd_id,
    whodd_c_old_version_id,
    whodd_c_new_version_id,
    country_code,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_c_countries_cd_id,
        src.whodd_c_old_version_id,
        src.whodd_c_new_version_id,
        src.country_code,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_c_countries_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

