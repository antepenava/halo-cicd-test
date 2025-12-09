-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329988122 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_delete_log.sql:null:abb7545bdcf0d7a2125472919549a4c6bcd322fc:create

create or replace force editionable view interface_datamart.vw_mpd_mp_delete_log (
    pk,
    mpd_mp_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_mp_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_mp_delete_log src;

