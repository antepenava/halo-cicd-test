-- liquibase formatted sql
-- changeset HALODB:1764329932119 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_device_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_device_delete_log.sql:null:6e97754d5e187466af22b7526f796ff2577f7034:create

create or replace force editionable view halodb.vw_mpd_device_delete_log (
    pk,
    mpd_device_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_device_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_device_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

