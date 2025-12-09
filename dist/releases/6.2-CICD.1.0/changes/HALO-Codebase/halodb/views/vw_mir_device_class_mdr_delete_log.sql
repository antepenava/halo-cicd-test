-- liquibase formatted sql
-- changeset HALODB:1764329928058 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_device_class_mdr_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_device_class_mdr_delete_log.sql:null:dec02762e1381e610d3ae9ff30dd43880d38a742:create

create or replace force editionable view halodb.vw_mir_device_class_mdr_delete_log (
    pk,
    mir_device_class_mdr_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_device_class_mdr_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_device_class_mdr_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

