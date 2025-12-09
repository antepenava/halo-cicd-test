-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329998201 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_whodd_sdg_scope_lx.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_whodd_sdg_scope_lx.sql:null:aaaa3de3c95deeebd0e384e22dac7c37d27680d6:create

create or replace force editionable view interface_datamart.vw_whodd_sdg_scope_lx (
    whodd_sdg_scope_lx_id,
    whodd_sdg_version_id,
    scope_lx_id,
    scope_name,
    language_code,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_sdg_scope_lx_id,
        src.whodd_sdg_version_id,
        src.scope_lx_id,
        src.scope_name,
        src.language_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_sdg_scope_lx src;

