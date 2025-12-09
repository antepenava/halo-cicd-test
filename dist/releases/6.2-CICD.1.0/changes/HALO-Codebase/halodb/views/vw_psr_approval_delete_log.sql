-- liquibase formatted sql
-- changeset HALODB:1764329938797 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_psr_approval_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_psr_approval_delete_log.sql:null:55131b733c14d2503fbd3bd55e70c31fedaece65:create

create or replace force editionable view halodb.vw_psr_approval_delete_log (
    pk,
    psr_approval_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.psr_approval_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.psr_approval_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

