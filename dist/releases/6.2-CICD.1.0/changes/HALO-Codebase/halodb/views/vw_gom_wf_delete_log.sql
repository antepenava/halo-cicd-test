-- liquibase formatted sql
-- changeset HALODB:1764329909221 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_wf_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_wf_delete_log.sql:null:e1b90dd8263801f7891b96bc6f57fd97190a88fa:create

create or replace force editionable view halodb.vw_gom_wf_delete_log (
    pk,
    gom_wf_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_wf_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_wf_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

