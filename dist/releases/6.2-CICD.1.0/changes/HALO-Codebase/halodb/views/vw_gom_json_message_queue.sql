-- liquibase formatted sql
-- changeset HALODB:1764329899509 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_json_message_queue.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_json_message_queue.sql:null:40ba9e896a2b8c29a10e813c1d6cb45ae3198826:create

create or replace force editionable view halodb.vw_gom_json_message_queue (
    gom_json_message_queue_id,
    json_data,
    session_id,
    created_timestamp,
    processed_timestamp,
    error_timestamp,
    entity_id
) as
    select
        src.gom_json_message_queue_id,
        src.json_data,
        src.session_id,
        src.created_timestamp,
        src.processed_timestamp,
        src.error_timestamp,
        src.entity_id
    from
        halodb.gom_json_message_queue src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

