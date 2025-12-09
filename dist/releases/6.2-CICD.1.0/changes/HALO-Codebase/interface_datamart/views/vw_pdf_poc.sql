-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329993395 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_pdf_poc.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_pdf_poc.sql:null:4124a38cc28219078327ec3ad529cec409d17519:create

create or replace force editionable view interface_datamart.vw_pdf_poc (
    created_at,
    pdf_data_json,
    pdf_dump_json,
    url,
    source_rowid
) as
    select
        src.created_at,
        src.pdf_data_json,
        src.pdf_dump_json,
        src.url,
        src.rowid as source_rowid
    from
        halodb.vw_pdf_poc src;

