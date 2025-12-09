-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329996902 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_organization.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_organization.sql:null:0b77c3f0f44ea331ba0ea0903e124bda4adf7ab3:create

create or replace force editionable view interface_datamart.vw_whodd_c_organization (
    whodd_c_organization_id,
    whodd_c_version_id,
    organization_id,
    name,
    country_code,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_organization_id,
        src.whodd_c_version_id,
        src.organization_id,
        src.name,
        src.country_code,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_organization src;

