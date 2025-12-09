create or replace force editionable view interface_datamart.vw_gom_xsd (
    schema_name,
    xsd_clob,
    xsd_xml,
    source_rowid
) as
    select
        src.schema_name,
        src.xsd_clob,
        src.xsd_xml,
        src.rowid as source_rowid
    from
        halodb.vw_gom_xsd src;


-- sqlcl_snapshot {"hash":"cc86ae8bedec7142098291d527c57f8719053bc2","type":"VIEW","name":"VW_GOM_XSD","schemaName":"INTERFACE_DATAMART","sxml":""}