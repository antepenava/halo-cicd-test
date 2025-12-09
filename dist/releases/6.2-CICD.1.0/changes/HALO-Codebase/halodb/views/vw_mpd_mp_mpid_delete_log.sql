-- liquibase formatted sql
-- changeset HALODB:1764329933653 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_mp_mpid_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_mp_mpid_delete_log.sql:null:b42e2e67a0387502d1d68d72b509b51a7ce909b6:create

create or replace force editionable view halodb.vw_mpd_mp_mpid_delete_log (
    pk,
    mpd_mp_mpid_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_mpid_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_mp_mpid_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

