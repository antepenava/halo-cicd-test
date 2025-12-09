create or replace force editionable view halodb.vw_edqm_adm_load (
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
        halodb.edqm_adm_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"93a8ed5d9db6214bd074001bcf0264c6b2ac9c95","type":"VIEW","name":"VW_EDQM_ADM_LOAD","schemaName":"HALODB","sxml":""}