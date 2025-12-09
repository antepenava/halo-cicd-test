-- liquibase formatted sql
-- changeset HALODB:1764329932619 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_message_detail.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_message_detail.sql:null:93123a2cd7216fa5ca44d2aba9fbe3ea0560bf84:create

create or replace force editionable view halodb.vw_mpd_message_detail (
    mpd_message_id,
    content_request,
    content_response,
    session_id,
    request_timestamp,
    response_timestamp,
    sender,
    msg_last_modified_date,
    comment_msg,
    hash_md5,
    content_length,
    mpd_message_result_id,
    entity_type_code,
    operation_type,
    sender_local_code,
    halo_code_in,
    halo_code_out,
    result_status,
    result_code,
    result_text,
    result_timestamp,
    bad_field,
    bad_value,
    last_modified_date
) as
    select
        m.mpd_message_id        as mpd_message_id,
        m.content_request       as content_request,
        m.content_response      as content_response,
        m.session_id            as session_id,
        m.request_timestamp     as request_timestamp,
        m.response_timestamp    as response_timestamp,
        m.sender                as sender,
        m.last_modified_date    as msg_last_modified_date,
        m.comment_msg           as comment_msg,
        m.hash_md5              as hash_md5,
        m.content_length        as content_length,
        r.mpd_message_result_id as mpd_message_result_id,
        r.entity_type_code      as entity_type_code,
        r.operation_type        as operation_type,
        r.sender_local_code     as sender_local_code,
        r.halo_code_in          as halo_code_in,
        r.halo_code_out         as halo_code_out,
        r.result_status         as result_status,
        r.result_code           as result_code,
        r.result_text           as result_text,
        r.result_timestamp      as result_timestamp,
        r.bad_field             as bad_field,
        r.bad_value             as bad_value,
        r.last_modified_date    as last_modified_date
    from
        halodb.mpd_message        m
        left join halodb.mpd_message_result r on m.mpd_message_id = r.mpd_message_id
                                                 and m.entity_id = r.entity_id
    where
        m.entity_id = 1
        or m.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

