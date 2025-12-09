-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329996175 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_b_substances.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_b_substances.sql:null:596192a033e17cb5f603176b24f783d1208fa2a3:create

create or replace force editionable view interface_datamart.vw_whodd_b_substances (
    whodd_b_substances_id,
    whodd_b_version_id,
    cas_number,
    substance_name,
    reference_year,
    reference_code,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_b_substances_id,
        src.whodd_b_version_id,
        src.cas_number,
        src.substance_name,
        src.reference_year,
        src.reference_code,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_b_substances src;

