create or replace force editionable view interface_datamart.vw_gom_device_import_log (
    batch_id,
    master_id,
    revision,
    doc_json,
    error_message,
    import_date,
    import_status,
    inc_number,
    version,
    version_json,
    source_rowid
) as
    select
        src.batch_id,
        src.master_id,
        src.revision,
        src.doc_json,
        src.error_message,
        src.import_date,
        src.import_status,
        src.inc_number,
        src.version,
        src.version_json,
        src.rowid as source_rowid
    from
        halodb.vw_gom_device_import_log src;


-- sqlcl_snapshot {"hash":"892f3bc568ed5bcf6ab68b04f05e3709d2d328f5","type":"VIEW","name":"VW_GOM_DEVICE_IMPORT_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}