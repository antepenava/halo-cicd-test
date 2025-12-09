-- liquibase formatted sql
-- changeset HALODB:1764329938108 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mq_message.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mq_message.sql:null:e2fd55278b4684ab3b97ff69c9e5abaed2de122f:create

create or replace force editionable view halodb.vw_mq_message (
    mq_message_id,
    master_id,
    revision,
    mq_code,
    content_request,
    content_response,
    request_timestamp,
    sender,
    session_id,
    entity_id
) as
    select
        mq_message_id,
        master_id,
        revision,
        mq_code,
        content_request,
        content_response,
        request_timestamp,
        sender,
        session_id,
        entity_id
    from
        halodb.mq_message src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

