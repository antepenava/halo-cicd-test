create or replace force editionable view interface_datamart.vw_gom_device_case_cleanup_list (
    master_id,
    revision,
    source_rowid
) as
    select
        src.master_id,
        src.revision,
        src.rowid as source_rowid
    from
        halodb.vw_gom_device_case_cleanup_list src;


-- sqlcl_snapshot {"hash":"faf6d30afeb80a2b9c6bb010169bc3227a2eec70","type":"VIEW","name":"VW_GOM_DEVICE_CASE_CLEANUP_LIST","schemaName":"INTERFACE_DATAMART","sxml":""}