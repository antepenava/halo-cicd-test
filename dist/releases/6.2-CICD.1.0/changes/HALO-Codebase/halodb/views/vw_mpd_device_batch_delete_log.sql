-- liquibase formatted sql
-- changeset HALODB:1764329932052 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_device_batch_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_device_batch_delete_log.sql:null:2219b63112e8b10a66c7bc56537cef0679f2589c:create

create or replace force editionable view halodb.vw_mpd_device_batch_delete_log (
    pk,
    mpd_device_batch_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_device_batch_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_device_batch_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

