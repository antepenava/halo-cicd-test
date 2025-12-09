create or replace force editionable view halodb.vw_gom_temp_lob_storage (
    id,
    created,
    blobobj,
    filename,
    created_by,
    clobobj,
    entity_id
) as
    select
        id,
        created,
        blobobj,
        filename,
        created_by,
        clobobj,
        src.entity_id
    from
        halodb.gom_temp_lob_storage src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"d543d3f958eb214eeaaf6efb4a7d24ab1a670420","type":"VIEW","name":"VW_GOM_TEMP_LOB_STORAGE","schemaName":"HALODB","sxml":""}