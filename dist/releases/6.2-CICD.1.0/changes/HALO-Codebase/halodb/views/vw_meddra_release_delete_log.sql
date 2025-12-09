-- liquibase formatted sql
-- changeset HALODB:1764329924066 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_release_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_release_delete_log.sql:null:4605eedd80cd4cf0c7d8f172ef7bf87f3b4e024c:create

create or replace force editionable view halodb.vw_meddra_release_delete_log (
    pk,
    meddra_release_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_release_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.meddra_release_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

