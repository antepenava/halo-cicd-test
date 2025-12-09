-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329995764 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_b_dsource.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_b_dsource.sql:null:1502539cee8ef30c893494f3a92d5213f3e60160:create

create or replace force editionable view interface_datamart.vw_whodd_b_dsource (
    whodd_b_dsource_id,
    whodd_b_version_id,
    reference_code,
    reference,
    country_code,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_b_dsource_id,
        src.whodd_b_version_id,
        src.reference_code,
        src.reference,
        src.country_code,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_b_dsource src;

