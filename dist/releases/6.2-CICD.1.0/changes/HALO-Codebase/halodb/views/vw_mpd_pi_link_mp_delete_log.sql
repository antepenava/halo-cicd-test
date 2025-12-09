-- liquibase formatted sql
-- changeset HALODB:1764329935322 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_pi_link_mp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_pi_link_mp_delete_log.sql:null:24a646b27e5895b3d4d973e96987172317698efd:create

create or replace force editionable view halodb.vw_mpd_pi_link_mp_delete_log (
    pk,
    mpd_pi_link_mp_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_pi_link_mp_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_pi_link_mp_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

