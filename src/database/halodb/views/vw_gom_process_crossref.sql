create or replace force editionable view halodb.vw_gom_process_crossref (
    crossref_id,
    master_id,
    master_revision,
    study_list,
    product_list,
    orgentity_list,
    territory_list,
    custom_1,
    custom_2,
    custom_3,
    custom_4,
    custom_5,
    page_id,
    child_sequence_no,
    entity_id
) as
    select
        src.crossref_id,
        src.master_id,
        src.master_revision,
        src.study_list,
        src.product_list,
        src.orgentity_list,
        src.territory_list,
        src.custom_1,
        src.custom_2,
        src.custom_3,
        src.custom_4,
        src.custom_5,
        src.page_id,
        src.child_sequence_no,
        src.entity_id
    from
        halodb.gom_process_crossref src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"c6023d145433918c8e2f34a731560d36ad0d335c","type":"VIEW","name":"VW_GOM_PROCESS_CROSSREF","schemaName":"HALODB","sxml":""}