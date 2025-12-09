-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329956958 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_attachment.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_attachment.sql:null:5886550f10fb0a514c34d3151ad58d6bf6c51374:create

create or replace force editionable view interface_datamart.vw_gom_attachment (
    gom_attachment_id,
    master_id,
    revision,
    object_store_ref_key,
    filename,
    title,
    description,
    author,
    comments,
    related_narrative,
    is_primary,
    doc_case_json,
    created_date,
    keywords,
    file_size,
    reference_notes,
    last_modified_date,
    source_rowid
) as
    select
        src.id    as gom_attachment_id,
        src.master_id,
        src.revision,
        src.object_store_ref_key,
        src.filename,
        src.title,
        src.description,
        src.author,
        src.comments,
        src.related_narrative,
        src.is_primary,
        src.doc_case_json,
        src.created_date,
        src.keywords,
        src.file_size,
        src.reference_notes,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_attachment src;

