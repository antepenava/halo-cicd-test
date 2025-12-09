-- liquibase formatted sql
-- changeset HALODB:1764329948076 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_sdg_scope_lx_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_sdg_scope_lx_cd.sql:null:9e2367cf159d35880c87bd9e99ed5bd470483388:create

create or replace force editionable view halodb.vw_whodd_sdg_scope_lx_cd (
    whodd_sdg_scope_lx_cd_id,
    whodd_sdg_old_version_id,
    whodd_sdg_new_version_id,
    scope_lx_id,
    cd_type,
    last_modified_date,
    entity_id
) as
    select
        src.whodd_sdg_scope_lx_cd_id,
        src.whodd_sdg_old_version_id,
        src.whodd_sdg_new_version_id,
        src.scope_lx_id,
        src.cd_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.whodd_sdg_scope_lx_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

