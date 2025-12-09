create or replace force editionable view interface_datamart.vw_mir_device_info_distrib (
    mir_device_info_distrib_id,
    mir_device_info_id,
    distrib_outside_eu,
    distrib_all_countries_flag,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_device_info_distrib_id,
        src.mir_device_info_id,
        src.distrib_outside_eu,
        src.distrib_all_countries_flag,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_device_info_distrib src;


-- sqlcl_snapshot {"hash":"42f92aad9d2097aa3b6ffd05c33d4b3af141358d","type":"VIEW","name":"VW_MIR_DEVICE_INFO_DISTRIB","schemaName":"INTERFACE_DATAMART","sxml":""}