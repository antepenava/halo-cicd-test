-- liquibase formatted sql
-- changeset HALODB:1764329898303 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_icsr_message_queue.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_icsr_message_queue.sql:null:0c7a31a87c2f14fb53f98b6b08cdd124358fab34:create

create or replace force editionable view halodb.vw_gom_e2br3_icsr_message_queue (
    error_timestamp,
    json_data,
    entity_id
) as
    select
        error_timestamp,
        json_data,
        src.entity_id
    from
        halodb.gom_e2br3_icsr_message_queue src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

