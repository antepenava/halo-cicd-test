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


-- sqlcl_snapshot {"hash":"4124a38cc28219078327ec3ad529cec409d17519","type":"VIEW","name":"VW_PDF_POC","schemaName":"INTERFACE_DATAMART","sxml":""}