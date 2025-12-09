-- liquibase formatted sql
-- changeset HALODB:1764329907453 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_temp_lob_storage.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_temp_lob_storage.sql:null:d543d3f958eb214eeaaf6efb4a7d24ab1a670420:create

create or replace force editionable view halodb.vw_gom_temp_lob_storage (
    id,
    created,
    blobobj,
    filename,
    created_by,
    clobobj,
    entity_id
) as
    select
        id,
        created,
        blobobj,
        filename,
        created_by,
        clobobj,
        src.entity_id
    from
        halodb.gom_temp_lob_storage src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

