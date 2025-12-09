-- liquibase formatted sql
-- changeset HALODB:1764329908843 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_users_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_users_delete_log.sql:null:3d4d311dbe8ef784afe8d865b3a493077825c467:create

create or replace force editionable view halodb.vw_gom_users_delete_log (
    pk,
    gom_users_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_users_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_users_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

