create or replace force editionable view interface_datamart.vw_idap_master_extract_detail (
    instance_id,
    substance_group_id,
    substance_group_master_id,
    master_id,
    revision,
    end_timestamp,
    error_message,
    file_content,
    file_name,
    file_type,
    low_level,
    middle_level,
    run_status,
    start_timestamp,
    substance_group_name,
    substance_group_revision,
    source_rowid
) as
    select
        src.instance_id,
        src.substance_group_id,
        src.substance_group_master_id,
        src.master_id,
        src.revision,
        src.end_timestamp,
        src.error_message,
        src.file_content,
        src.file_name,
        src.file_type,
        src.low_level,
        src.middle_level,
        src.run_status,
        src.start_timestamp,
        src.substance_group_name,
        src.substance_group_revision,
        src.rowid as source_rowid
    from
        halodb.vw_idap_master_extract_detail src;


-- sqlcl_snapshot {"hash":"15aa1563bea0ea570a8c7296c1802f509b1071a9","type":"VIEW","name":"VW_IDAP_MASTER_EXTRACT_DETAIL","schemaName":"INTERFACE_DATAMART","sxml":""}