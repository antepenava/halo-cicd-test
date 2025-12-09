-- liquibase formatted sql
-- changeset HALODB:1764329910987 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_halo_bot_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_halo_bot_log.sql:null:40efc52c1fe406968fce3345098794a0a98b8581:create

create or replace force editionable view halodb.vw_halo_bot_log (
    id,
    start_time,
    end_time,
    error_desc,
    parallel_job,
    entity_id
) as
    select
        src.id,
        src.start_time,
        src.end_time,
        src.error_desc,
        src.parallel_job,
        src.entity_id
    from
        halodb.halo_bot_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

