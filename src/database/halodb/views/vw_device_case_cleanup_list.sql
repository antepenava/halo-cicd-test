create or replace force editionable view halodb.vw_device_case_cleanup_list (
    master_id,
    version
) as
    select
        master_id,
        version
    from
        halodb.device_case_cleanup_list src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"a0778091eb03dd49d7e9371df56c7e3684b75d94","type":"VIEW","name":"VW_DEVICE_CASE_CLEANUP_LIST","schemaName":"HALODB","sxml":""}