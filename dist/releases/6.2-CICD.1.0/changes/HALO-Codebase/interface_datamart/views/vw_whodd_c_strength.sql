-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329997204 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_strength.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_strength.sql:null:e689e815f51c5247f337f553b1005583a8608b18:create

create or replace force editionable view interface_datamart.vw_whodd_c_strength (
    whodd_c_strength_id,
    whodd_c_version_id,
    strength_id,
    strength_text,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_strength_id,
        src.whodd_c_version_id,
        src.strength_id,
        src.strength_text,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_strength src;

