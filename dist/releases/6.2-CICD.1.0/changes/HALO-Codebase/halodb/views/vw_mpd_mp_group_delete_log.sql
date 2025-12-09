-- liquibase formatted sql
-- changeset HALODB:1764329933228 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_mp_group_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_mp_group_delete_log.sql:null:7cabe0ce5bb5251cb38fa93a4439069472e2a7e9:create

create or replace force editionable view halodb.vw_mpd_mp_group_delete_log (
    pk,
    mpd_mp_group_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_group_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_mp_group_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

