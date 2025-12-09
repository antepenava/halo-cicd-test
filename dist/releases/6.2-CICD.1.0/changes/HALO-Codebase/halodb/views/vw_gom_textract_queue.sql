-- liquibase formatted sql
-- changeset HALODB:1764329907979 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_textract_queue.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_textract_queue.sql:null:2df1525c7592b4b4a673b833462786475eee4d57:create

create or replace force editionable view halodb.vw_gom_textract_queue (
    jobid,
    created,
    completed,
    master_id,
    ws_response,
    object_store_ref_key,
    entity_id
) as
    select
        src.jobid,
        src.created,
        src.completed,
        src.master_id,
        src.ws_response,
        src.object_store_ref_key,
        src.entity_id
    from
        halodb.gom_textract_queue src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

