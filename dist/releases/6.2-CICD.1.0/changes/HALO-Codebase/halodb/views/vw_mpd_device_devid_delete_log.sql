-- liquibase formatted sql
-- changeset HALODB:1764329932258 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_device_devid_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_device_devid_delete_log.sql:null:0de3513e5ed0533c0cdaa96fe41d9c882d42ed7a:create

create or replace force editionable view halodb.vw_mpd_device_devid_delete_log (
    pk,
    mpd_device_devid_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_device_devid_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_device_devid_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

