-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329964933 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_pdf_annotations.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_pdf_annotations.sql:null:eaa4d36830aec84d06664ccaa920f01e622691e4:create

create or replace force editionable view interface_datamart.vw_gom_pdf_annotations (
    id,
    application_page_id,
    attachment_id,
    metadata_id,
    master_id,
    revision,
    annotation_color_b,
    annotation_color_g,
    annotation_color_r,
    annotation_coordinates,
    annotation_page,
    annotation_string,
    created_date,
    dataelement_name,
    filename,
    metadata_status,
    object_store_ref_key,
    source,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.application_page_id,
        src.attachment_id,
        src.metadata_id,
        src.master_id,
        src.revision,
        src.annotation_color_b,
        src.annotation_color_g,
        src.annotation_color_r,
        src.annotation_coordinates,
        src.annotation_page,
        src.annotation_string,
        src.created_date,
        src.dataelement_name,
        src.filename,
        src.metadata_status,
        src.object_store_ref_key,
        src.source,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_pdf_annotations src;

