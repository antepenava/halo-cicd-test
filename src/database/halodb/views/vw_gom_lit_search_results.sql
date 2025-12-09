create or replace force editionable view halodb.vw_gom_lit_search_results (
    id,
    master_id,
    created,
    updated,
    payload,
    status,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.created,
        src.updated,
        src.payload,
        src.status,
        src.entity_id
    from
        halodb.gom_lit_search_results src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"b41dcd8f3c01451d50f0e3c9e70c9f2bbeed979a","type":"VIEW","name":"VW_GOM_LIT_SEARCH_RESULTS","schemaName":"HALODB","sxml":""}