create or replace force editionable view interface_datamart.vw_gom_meddra_dict_xml_full (
    data,
    data_long,
    data_raw,
    language,
    version,
    source_rowid
) as
    select
        src.data,
        src.data_long,
        src.data_raw,
        src.language,
        src.version,
        src.rowid as source_rowid
    from
        halodb.vw_gom_meddra_dict_xml_full src;


-- sqlcl_snapshot {"hash":"3fa4d52c5c301f7a57877cb529afe155ec4f24ac","type":"VIEW","name":"VW_GOM_MEDDRA_DICT_XML_FULL","schemaName":"INTERFACE_DATAMART","sxml":""}