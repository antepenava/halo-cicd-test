create or replace force editionable view interface_datamart.vw_gom_e2br3_ack_imp_queue (
    xml_record_id,
    subm_master_id,
    xml_file_name,
    xml_data,
    xml_load_date,
    processed,
    last_modified_date,
    source_rowid
) as
    select
        src.xml_record_id,
        src.subm_master_id,
        src.xml_file_name,
        src.xml_data,
        src.xml_load_date,
        src.processed,
        greatest(src.xml_load_date, src.processed) as last_modified_date,
        src.rowid                                  as source_rowid
    from
        halodb.vw_gom_e2br3_ack_imp_queue src;


-- sqlcl_snapshot {"hash":"a6e4d49333afa501b11cfb79004491184f536acf","type":"VIEW","name":"VW_GOM_E2BR3_ACK_IMP_QUEUE","schemaName":"INTERFACE_DATAMART","sxml":""}