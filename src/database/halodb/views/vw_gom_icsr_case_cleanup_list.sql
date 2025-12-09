create or replace force editionable view halodb.vw_gom_icsr_case_cleanup_list (
    gom_icsr_case_cleanup_list_id,
    master_id,
    version,
    entity_id
) as
    select
        src.gom_icsr_case_cleanup_list_id,
        src.master_id,
        src.version,
        src.entity_id
    from
        halodb.gom_icsr_case_cleanup_list src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"630eff32dc41cbf8db2496f13f737886cc50edaa","type":"VIEW","name":"VW_GOM_ICSR_CASE_CLEANUP_LIST","schemaName":"HALODB","sxml":""}