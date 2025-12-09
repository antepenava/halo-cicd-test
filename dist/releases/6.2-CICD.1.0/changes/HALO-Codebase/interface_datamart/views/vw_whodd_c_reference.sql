-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329997153 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_reference.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_reference.sql:null:a07e92ab2396c5fa691efc9fd7e1f408d45ef0a0:create

create or replace force editionable view interface_datamart.vw_whodd_c_reference (
    whodd_c_reference_id,
    whodd_c_version_id,
    reference_code,
    reference,
    country_code,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_reference_id,
        src.whodd_c_version_id,
        src.reference_code,
        src.reference,
        src.country_code,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_reference src;

