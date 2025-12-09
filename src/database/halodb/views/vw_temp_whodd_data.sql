create or replace force editionable view halodb.vw_temp_whodd_data (
    master_id,
    revision,
    entity_id,
    id,
    whodrug_code,
    whodrug_name,
    whodrug_type,
    whodrug_name_os,
    whodrug_name_cmd,
    whodrug_name_int,
    whodrug_name_nad
) as
    select
        master_id,
        revision,
        entity_id,
        id,
        whodrug_code,
        whodrug_name,
        whodrug_type,
        whodrug_name_os,
        whodrug_name_cmd,
        whodrug_name_int,
        whodrug_name_nad
    from
        halodb.temp_whodd_data src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('HALO_CTX', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"53d9f5a1b0e148c59593f3903a2ca08fc80625c3","type":"VIEW","name":"VW_TEMP_WHODD_DATA","schemaName":"HALODB","sxml":""}