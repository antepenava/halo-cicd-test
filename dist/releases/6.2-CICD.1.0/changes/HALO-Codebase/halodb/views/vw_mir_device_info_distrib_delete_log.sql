-- liquibase formatted sql
-- changeset HALODB:1764329928421 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_device_info_distrib_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_device_info_distrib_delete_log.sql:null:8c02a3826adbd01e3dec3f8d91e6ff1580e2a714:create

create or replace force editionable view halodb.vw_mir_device_info_distrib_delete_log (
    pk,
    mir_device_info_distrib_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_device_info_distrib_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_device_info_distrib_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

