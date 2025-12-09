create or replace force editionable view interface_datamart.vw_device_case_cleanup_list (
    master_id,
    version,
    source_rowid
) as
    select
        src.master_id,
        src.version,
        src.rowid as source_rowid
    from
        halodb.vw_device_case_cleanup_list src;


-- sqlcl_snapshot {"hash":"3cabf15ccab45c05896b457ca9487dd368263ec1","type":"VIEW","name":"VW_DEVICE_CASE_CLEANUP_LIST","schemaName":"INTERFACE_DATAMART","sxml":""}