-- liquibase formatted sql
-- changeset HALODB:1764329890400 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_cvw_export_status_queue.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_cvw_export_status_queue.sql:null:e186ff08100988de32d6f06632711da2fe5b42f8:create

create or replace force editionable view halodb.vw_gom_cvw_export_status_queue (
    queue_id,
    master_id,
    status,
    revision,
    last_modified_date,
    entity_id
) as
    select
        src.queue_id,
        src.master_id,
        src.status,
        src.revision,
        src.last_modified_date,
        src.entity_id
    from
        gom_cvw_export_status_queue src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

