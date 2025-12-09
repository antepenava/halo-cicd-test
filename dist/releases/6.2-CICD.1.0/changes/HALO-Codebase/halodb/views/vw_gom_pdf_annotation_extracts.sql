-- liquibase formatted sql
-- changeset HALODB:1764329903353 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_pdf_annotation_extracts.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_pdf_annotation_extracts.sql:null:3dbc5ab0b43f944abf23d7094f0c8b8a466187e7:create

create or replace force editionable view halodb.vw_gom_pdf_annotation_extracts (
    id,
    key,
    attachment_id,
    json_response,
    created_date,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.key,
        src.attachment_id,
        src.json_response,
        src.created_date,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_pdf_annotation_extracts src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

