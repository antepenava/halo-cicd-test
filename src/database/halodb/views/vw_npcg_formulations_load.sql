create or replace force editionable view halodb.vw_npcg_formulations_load (
    npcg_formulation_id,
    npcg_id,
    formulation_id,
    npcg_formulation_group,
    created_date,
    last_updated_date
) as
    select
        src.npcg_formulation_id,
        src.npcg_id,
        src.formulation_id,
        src.npcg_formulation_group,
        src.created_date,
        src.last_updated_date
    from
        halodb.npcg_formulations_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"22f9dbb3cfa16452b0fdf14b99c7fdefe3268a46","type":"VIEW","name":"VW_NPCG_FORMULATIONS_LOAD","schemaName":"HALODB","sxml":""}