-- liquibase formatted sql
-- changeset HALODB:1764329931217 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_reporter_details_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_reporter_details_delete_log.sql:null:6b46d2f782f3909c86f5296b2d24ce1b5606be1d:create

create or replace force editionable view halodb.vw_mir_reporter_details_delete_log (
    pk,
    mir_reporter_details_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_reporter_details_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_reporter_details_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

