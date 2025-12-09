-- liquibase formatted sql
-- changeset HALODB:1764329932766 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_message_result_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_message_result_delete_log.sql:null:f4e9636ab6f56ab3b5dadaf2f7fb9567abe442c2:create

create or replace force editionable view halodb.vw_mpd_message_result_delete_log (
    pk,
    mpd_message_result_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_message_result_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_message_result_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

