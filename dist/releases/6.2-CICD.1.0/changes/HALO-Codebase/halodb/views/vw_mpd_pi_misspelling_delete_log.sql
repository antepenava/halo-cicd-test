-- liquibase formatted sql
-- changeset HALODB:1764329935445 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_pi_misspelling_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_pi_misspelling_delete_log.sql:null:69f795590d18710ffdc10d25a60ff13afcb469d7:create

create or replace force editionable view halodb.vw_mpd_pi_misspelling_delete_log (
    pk,
    mpd_pi_misspelling_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_pi_misspelling_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_pi_misspelling_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

