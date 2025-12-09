create or replace force editionable view halodb.vw_edqm_phf_load (
    expanded_code,
    status,
    term,
    domain
) as
    select
        expanded_code,
        status,
        term,
        domain
    from
        halodb.edqm_phf_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"846d9dffd7968fde04a067245e33e6ff7399f460","type":"VIEW","name":"VW_EDQM_PHF_LOAD","schemaName":"HALODB","sxml":""}