-- liquibase formatted sql
-- changeset HALODB:1764329929299 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_initial_reporter_info_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_initial_reporter_info_delete_log.sql:null:b627b669b50b14d80a1d5e6e34e8a875e6ae8f28:create

create or replace force editionable view halodb.vw_mir_initial_reporter_info_delete_log (
    pk,
    mir_initial_reporter_info_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_initial_reporter_info_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_initial_reporter_info_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

