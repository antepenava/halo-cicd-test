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


-- sqlcl_snapshot {"hash":"78599f922a246b6c9817b049c75c38f19191c515","type":"VIEW","name":"VW_GOM_DOC_TEMP","schemaName":"INTERFACE_DATAMART","sxml":""}