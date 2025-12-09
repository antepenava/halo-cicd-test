-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329964863 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_pdf_annotation_extracts.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_pdf_annotation_extracts.sql:null:a564a75bdd28ae91986b9208f0e751a3867eb485:create

create or replace force editionable view interface_datamart.vw_gom_pdf_annotation_extracts (
    id,
    attachment_id,
    created_date,
    json_response,
    key,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.attachment_id,
        src.created_date,
        src.json_response,
        src.key,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_pdf_annotation_extracts src;

