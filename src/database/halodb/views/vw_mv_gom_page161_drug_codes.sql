create or replace force editionable view halodb.vw_mv_gom_page161_drug_codes (
    drugcode,
    child_id,
    child_revision
) as
    select
        drugcode,
        child_id,
        child_revision
    from
        halodb.mv_gom_page161_drug_codes
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"9c005fcb8f01d7fdf304aaa87732bddd5e00b054","type":"VIEW","name":"VW_MV_GOM_PAGE161_DRUG_CODES","schemaName":"HALODB","sxml":""}