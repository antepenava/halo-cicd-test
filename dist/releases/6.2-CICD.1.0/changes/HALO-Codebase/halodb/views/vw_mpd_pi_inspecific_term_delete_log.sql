-- liquibase formatted sql
-- changeset HALODB:1764329935110 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_pi_inspecific_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_pi_inspecific_term_delete_log.sql:null:986000f5506298f47c798079c04de6b7f724d83d:create

create or replace force editionable view halodb.vw_mpd_pi_inspecific_term_delete_log (
    pk,
    mpd_pi_inspecific_term_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_pi_inspecific_term_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_pi_inspecific_term_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

