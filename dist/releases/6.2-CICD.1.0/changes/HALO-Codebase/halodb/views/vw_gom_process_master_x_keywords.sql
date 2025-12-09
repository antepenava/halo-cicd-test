-- liquibase formatted sql
-- changeset HALODB:1764329905023 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_master_x_keywords.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_master_x_keywords.sql:null:e6dae8fe287770438b21d4140adcefe908b06a7d:create

create or replace force editionable view halodb.vw_gom_process_master_x_keywords (
    id,
    master_id,
    keyword,
    context,
    confidence,
    create_time,
    modified_time,
    score,
    modified_by,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.keyword,
        src.context,
        src.confidence,
        src.create_time,
        src.modified_time,
        src.score,
        src.modified_by,
        src.entity_id
    from
        halodb.gom_process_master_x_keywords src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

