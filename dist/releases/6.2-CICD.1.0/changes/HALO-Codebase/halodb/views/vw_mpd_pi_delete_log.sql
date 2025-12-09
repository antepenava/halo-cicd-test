-- liquibase formatted sql
-- changeset HALODB:1764329934968 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_pi_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_pi_delete_log.sql:null:190f66f12c09878d2ffaa0bd4983d44c8218a1ec:create

create or replace force editionable view halodb.vw_mpd_pi_delete_log (
    pk,
    mpd_pi_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_pi_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_pi_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

