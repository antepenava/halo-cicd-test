create or replace force editionable view halodb.vw_gom_orgentity_x_orgentity (
    oxo_id,
    oxo_orgentity_id,
    oxo_orgentity_linked_id,
    oxo_orgentity_revision,
    last_modified_date,
    entity_id
) as
    select
        src.oxo_id,
        src.oxo_orgentity_id,
        src.oxo_orgentity_linked_id,
        src.oxo_orgentity_revision,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_orgentity_x_orgentity src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"338557e36b29d8a8a4e23879a35cfa8c4977d875","type":"VIEW","name":"VW_GOM_ORGENTITY_X_ORGENTITY","schemaName":"HALODB","sxml":""}