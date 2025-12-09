-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329987813 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_message_result_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_message_result_delete_log.sql:null:c6268100d94cda70a9035206e99d8c4b6b9ca0c7:create

create or replace force editionable view interface_datamart.vw_mpd_message_result_delete_log (
    pk,
    mpd_message_result_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_message_result_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_message_result_delete_log src;

