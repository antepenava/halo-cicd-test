create or replace force editionable view halodb.vw_npcg_load (
    npcg_id,
    npcg_name,
    npcg_name_desc,
    created_date,
    last_updated_date,
    npcg_recur_id,
    other_agency
) as
    select
        src.npcg_id,
        src.npcg_name,
        src.npcg_name_desc,
        src.created_date,
        src.last_updated_date,
        src.npcg_recur_id,
        src.other_agency
    from
        halodb.npcg_load src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"ae6c69fcf019b948b4b286f9bdea62a159a8c270","type":"VIEW","name":"VW_NPCG_LOAD","schemaName":"HALODB","sxml":""}