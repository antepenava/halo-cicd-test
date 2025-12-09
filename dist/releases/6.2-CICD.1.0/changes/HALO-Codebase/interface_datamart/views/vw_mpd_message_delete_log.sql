-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329987670 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_message_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_message_delete_log.sql:null:e9259179df583a7a65a65b76d5fb383136c55b4d:create

create or replace force editionable view interface_datamart.vw_mpd_message_delete_log (
    pk,
    mpd_message_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_message_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_message_delete_log src;

