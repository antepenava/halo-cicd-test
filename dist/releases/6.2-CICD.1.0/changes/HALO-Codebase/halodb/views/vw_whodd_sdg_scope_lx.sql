-- liquibase formatted sql
-- changeset HALODB:1764329948009 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_sdg_scope_lx.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_sdg_scope_lx.sql:null:ce440c35d7f8e570bfd45446f65c3c7c9a1b135e:create

create or replace force editionable view halodb.vw_whodd_sdg_scope_lx (
    whodd_sdg_scope_lx_id,
    whodd_sdg_version_id,
    scope_lx_id,
    scope_name,
    language_code,
    last_modified_date
) as
    select
        src.whodd_sdg_scope_lx_id,
        src.whodd_sdg_version_id,
        src.scope_lx_id,
        src.scope_name,
        src.language_code,
        src.last_modified_date
    from
        halodb.whodd_sdg_scope_lx src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

