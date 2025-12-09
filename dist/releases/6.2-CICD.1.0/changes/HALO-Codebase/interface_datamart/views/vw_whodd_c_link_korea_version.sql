-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329996757 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_c_link_korea_version.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_c_link_korea_version.sql:null:57978c35ce6dac5302cecb4e9d9e3b0884d57d21:create

create or replace force editionable view interface_datamart.vw_whodd_c_link_korea_version (
    whodd_c_link_korea_version_id,
    version,
    short_version,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_link_korea_version_id,
        src.version,
        src.short_version,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_link_korea_version src;

