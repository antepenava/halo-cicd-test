-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329996104 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_b_manufacturers.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_b_manufacturers.sql:null:9be8ca77635be7603c274ec0e40a71ce38870ca3:create

create or replace force editionable view interface_datamart.vw_whodd_b_manufacturers (
    whodd_b_manufacturers_id,
    whodd_b_version_id,
    company_code,
    name,
    country_code,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_b_manufacturers_id,
        src.whodd_b_version_id,
        src.company_code,
        src.name,
        src.country_code,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_b_manufacturers src;

