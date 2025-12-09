create or replace force editionable view halodb.vw_gom_device_comm_import_log (
    gom_device_comm_import_log_id,
    batch_id,
    inc_number,
    comm_version,
    master_id,
    revision,
    import_status,
    error_message,
    version_json,
    doc_json,
    import_date,
    entity_id
) as
    select
        src.gom_device_comm_import_log_id,
        src.batch_id,
        src.inc_number,
        src.comm_version,
        src.master_id,
        src.revision,
        src.import_status,
        src.error_message,
        src.version_json,
        src.doc_json,
        src.import_date,
        src.entity_id
    from
        halodb.gom_device_comm_import_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"65a294a6579c02e79e42f89fd24b2f2dd4566fff","type":"VIEW","name":"VW_GOM_DEVICE_COMM_IMPORT_LOG","schemaName":"HALODB","sxml":""}