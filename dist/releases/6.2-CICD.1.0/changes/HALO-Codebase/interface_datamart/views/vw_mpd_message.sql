-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329987601 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_message.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_message.sql:null:bb34d5fd964bbf8b2218039087036c032fd58b94:create

create or replace force editionable view interface_datamart.vw_mpd_message (
    mpd_message_id,
    session_id,
    comment_msg,
    content_length,
    content_request,
    content_response,
    hash_md5,
    request_timestamp,
    response_timestamp,
    sender,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_message_id,
        src.session_id,
        src.comment_msg,
        src.content_length,
        src.content_request,
        src.content_response,
        src.hash_md5,
        src.request_timestamp,
        src.response_timestamp,
        src.sender,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_message src;

