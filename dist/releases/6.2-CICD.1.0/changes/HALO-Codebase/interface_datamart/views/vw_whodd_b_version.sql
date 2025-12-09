-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329996242 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_b_version.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_b_version.sql:null:03ea531276db2a193d251554a474e62147f5d29f:create

create or replace force editionable view interface_datamart.vw_whodd_b_version (
    whodd_b_version_id,
    version,
    short_version,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_b_version_id,
        src.version,
        src.short_version,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_b_version src;

