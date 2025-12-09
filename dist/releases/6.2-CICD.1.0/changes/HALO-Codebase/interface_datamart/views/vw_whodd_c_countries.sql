-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329996381 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_countries.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_countries.sql:null:f54402145b09fa73da2c7c628acf6279aed956e8:create

create or replace force editionable view interface_datamart.vw_whodd_c_countries (
    whodd_c_countries_id,
    whodd_c_version_id,
    country_code,
    country_name,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_countries_id,
        src.whodd_c_version_id,
        src.country_code,
        src.country_name,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_countries src;

