-- liquibase formatted sql
-- changeset HALODB:1764329887871 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_blobs.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_blobs.sql:null:90076dfab74dded9221281f6c2f4676811a79cca:create

create or replace force editionable view halodb.vw_gom_blobs (
    id,
    attachment,
    filename,
    report_id,
    base64,
    processed,
    processed_date,
    entity_id
) as
    select
        id,
        attachment,
        filename,
        report_id,
        base64,
        processed,
        processed_date,
        src.entity_id
    from
        halodb.gom_blobs src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

