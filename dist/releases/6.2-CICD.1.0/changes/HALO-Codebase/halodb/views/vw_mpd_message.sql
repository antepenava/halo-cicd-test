-- liquibase formatted sql
-- changeset HALODB:1764329932414 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_message.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_message.sql:null:b67dab898e02e17016077657012189046a645515:create

create or replace force editionable view halodb.vw_mpd_message (
    mpd_message_id,
    content_request,
    content_response,
    session_id,
    request_timestamp,
    response_timestamp,
    sender,
    last_modified_date,
    comment_msg,
    hash_md5,
    content_length
) as
    select
        src.mpd_message_id,
        src.content_request,
        src.content_response,
        src.session_id,
        src.request_timestamp,
        src.response_timestamp,
        src.sender,
        src.last_modified_date,
        src.comment_msg,
        src.hash_md5,
        src.content_length
    from
        halodb.mpd_message src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

