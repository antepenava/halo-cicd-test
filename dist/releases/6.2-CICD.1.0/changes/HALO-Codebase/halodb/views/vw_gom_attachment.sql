-- liquibase formatted sql
-- changeset HALODB:1764329887478 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_attachment.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_attachment.sql:null:840e79adcc79f9e6a695099d56f8176c52c0c535:create

create or replace force editionable view halodb.vw_gom_attachment (
    id,
    master_id,
    revision,
    object_store_ref_key,
    filename,
    title,
    description,
    author,
    comments,
    related_narrative,
    last_modified_date,
    is_primary,
    doc_case_json,
    created_date,
    keywords,
    file_size,
    reference_notes,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.object_store_ref_key,
        src.filename,
        src.title,
        src.description,
        src.author,
        src.comments,
        src.related_narrative,
        src.last_modified_date,
        src.is_primary,
        src.doc_case_json,
        src.created_date,
        src.keywords,
        src.file_size,  -- Pre B1?
        src.reference_notes,
        src.entity_id
    from
        halodb.gom_attachment src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

