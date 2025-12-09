-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329997257 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_substance.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_substance.sql:null:0b3b99cb49efbc6504da257790920d2d41f2b199:create

create or replace force editionable view interface_datamart.vw_whodd_c_substance (
    whodd_c_substance_id,
    whodd_c_version_id,
    substance_id,
    cas_number,
    language_code,
    substance_name,
    reference_year,
    reference_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_substance_id,
        src.whodd_c_version_id,
        src.substance_id,
        src.cas_number,
        src.language_code,
        src.substance_name,
        src.reference_year,
        src.reference_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_substance src;

