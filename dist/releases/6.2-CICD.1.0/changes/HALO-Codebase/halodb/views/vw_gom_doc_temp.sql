-- liquibase formatted sql
-- changeset HALODB:1764329891964 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_doc_temp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_doc_temp.sql:null:32e236c8203f81e2be282a9f303e053d3952f978:create

create or replace force editionable view halodb.vw_gom_doc_temp (
    gom_doc_temp_id,
    filename,
    adr_number,
    document_data,
    documentid,
    entity_id
) as
    select
        src.gom_doc_temp_id,
        src.filename,
        src.adr_number,
        src.document_data,
        src.documentid,
        src.entity_id
    from
        halodb.gom_doc_temp src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

