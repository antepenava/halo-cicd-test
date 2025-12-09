-- liquibase formatted sql
-- changeset HALODB:1764329903460 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_pdf_annotations.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_pdf_annotations.sql:null:6b385581b58644e71ff4039502b9e016daef34b5:create

create or replace force editionable view halodb.vw_gom_pdf_annotations (
    id,
    source,
    master_id,
    revision,
    object_store_ref_key,
    filename,
    attachment_id,
    annotation_string,
    annotation_color_r,
    annotation_color_g,
    annotation_color_b,
    annotation_page,
    annotation_coordinates,
    metadata_id,
    metadata_status,
    application_page_id,
    dataelement_name,
    created_date,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.source,
        src.master_id,
        src.revision,
        src.object_store_ref_key,
        src.filename,
        src.attachment_id,
        src.annotation_string,
        src.annotation_color_r,
        src.annotation_color_g,
        src.annotation_color_b,
        src.annotation_page,
        src.annotation_coordinates,
        src.metadata_id,
        src.metadata_status,
        src.application_page_id,
        src.dataelement_name,
        src.created_date,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_pdf_annotations src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

