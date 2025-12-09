create or replace force editionable view interface_datamart.vw_idap_master_extract (
    instance_id,
    master_id,
    revision,
    batch_filename,
    batch_zip,
    end_timestamp,
    error_message,
    master_title,
    run_status,
    start_timestamp,
    source_rowid
) as
    select
        src.instance_id,
        src.master_id,
        src.revision,
        src.batch_filename,
        src.batch_zip,
        src.end_timestamp,
        src.error_message,
        src.master_title,
        src.run_status,
        src.start_timestamp,
        src.rowid as source_rowid
    from
        halodb.vw_idap_master_extract src;


-- sqlcl_snapshot {"hash":"cbb37b10ae7eabab3782c5bf808e018e53db3d6f","type":"VIEW","name":"VW_IDAP_MASTER_EXTRACT","schemaName":"INTERFACE_DATAMART","sxml":""}