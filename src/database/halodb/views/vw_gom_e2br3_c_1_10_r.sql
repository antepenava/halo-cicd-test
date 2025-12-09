create or replace force editionable view halodb.vw_gom_e2br3_c_1_10_r (
    id,
    master_id,
    revision,
    seq_num,
    c_1_10_r,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.c_1_10_r,
   --SRC.C_1_10_R_LOCAL,   -- B5   -- Dropped
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_c_1_10_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"3b89c4028927e8498e7d694e4eee36f7a2d3918f","type":"VIEW","name":"VW_GOM_E2BR3_C_1_10_R","schemaName":"HALODB","sxml":""}