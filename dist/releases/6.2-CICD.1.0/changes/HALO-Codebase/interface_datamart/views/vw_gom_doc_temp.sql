-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329960343 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_doc_temp.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_doc_temp.sql:null:78599f922a246b6c9817b049c75c38f19191c515:create

create or replace force editionable view interface_datamart.vw_gom_doc_temp (
    adr_number,
    documentid,
    document_data,
    filename,
    source_rowid
) as
    select
        src.adr_number,
        src.documentid,
        src.document_data,
        src.filename,
        src.rowid as source_rowid
    from
        halodb.vw_gom_doc_temp src;

