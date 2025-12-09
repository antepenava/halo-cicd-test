-- liquibase formatted sql
-- changeset HALODB:1764329892769 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_argus_message_queue.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_argus_message_queue.sql:null:f88e3c75efbefbe4d07ecaa0f94fcbfb077c771d:create

create or replace force editionable view halodb.vw_gom_e2br3_argus_message_queue (
    error_timestamp,
    json_data,
    entity_id
) as
    select
        error_timestamp,
        json_data,
        entity_id
    from
        halodb.gom_e2br3_argus_message_queue src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

