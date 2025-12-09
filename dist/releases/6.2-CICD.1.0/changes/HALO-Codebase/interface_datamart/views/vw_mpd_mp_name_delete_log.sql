-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329988840 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_name_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_name_delete_log.sql:null:d0e8a10f028104160cd3298be1561a8ff3e691ee:create

create or replace force editionable view interface_datamart.vw_mpd_mp_name_delete_log (
    pk,
    mpd_mp_name_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_name_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_name_delete_log src;

