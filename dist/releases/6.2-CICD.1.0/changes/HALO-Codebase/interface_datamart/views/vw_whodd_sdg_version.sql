-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329998260 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_sdg_version.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_sdg_version.sql:null:8e66df2c830701ed0c43ecab213eb4d7e9ba6fca:create

create or replace force editionable view interface_datamart.vw_whodd_sdg_version (
    whodd_sdg_version_id,
    version,
    short_version,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_sdg_version_id,
        src.version,
        src.short_version,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_sdg_version src;

