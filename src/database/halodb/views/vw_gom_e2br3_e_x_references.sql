create or replace force editionable view halodb.vw_gom_e2br3_e_x_references (
    gom_e2br3_e_x_references_id,
    master_id,
    revision,
    ref_type,
    ref_value,
    last_modified_date,
    entity_id
) as
    select
        src.gom_e2br3_e_x_references_id,
        src.master_id,
        src.revision,
        src.ref_type,
        src.ref_value,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_e_x_references src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"6a5834f83d9e9a015737af5de4773af33a250333","type":"VIEW","name":"VW_GOM_E2BR3_E_X_REFERENCES","schemaName":"HALODB","sxml":""}