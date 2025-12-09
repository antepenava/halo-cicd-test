-- liquibase formatted sql
-- changeset HALODB:1764329902803 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_orgentities_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_orgentities_delete_log.sql:null:258a36a5ec5a2fe7b4a9df8bb2c103ef1278c192:create

create or replace force editionable view halodb.vw_gom_orgentities_delete_log (
    pk,
    gom_orgentities_id,
    revision,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_orgentities_id,
        src.revision,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_orgentities_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

