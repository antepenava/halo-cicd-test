-- liquibase formatted sql
-- changeset HALODB:1764329927902 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_device_class_ivdr_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_device_class_ivdr_delete_log.sql:null:27c6652f42429469a330845140949dd662a91d31:create

create or replace force editionable view halodb.vw_mir_device_class_ivdr_delete_log (
    pk,
    mir_device_class_ivdr_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_device_class_ivdr_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_device_class_ivdr_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

