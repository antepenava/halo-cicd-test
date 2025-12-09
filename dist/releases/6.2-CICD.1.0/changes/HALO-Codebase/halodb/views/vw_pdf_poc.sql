-- liquibase formatted sql
-- changeset HALODB:1764329938654 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_pdf_poc.sql
-- sqlcl_snapshot src/database/halodb/views/vw_pdf_poc.sql:null:4b1f3b528db471f5b8e506133dcaa0a19fa8397c:create

create or replace force editionable view halodb.vw_pdf_poc (
    url,
    pdf_data_json,
    pdf_dump_json,
    created_at
) as
    select
        src.url,
        src.pdf_data_json,
        src.pdf_dump_json,
        src.created_at
    from
        halodb.pdf_poc src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

