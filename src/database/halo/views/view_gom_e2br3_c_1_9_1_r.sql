create or replace force editionable view halo.view_gom_e2br3_c_1_9_1_r (
    master_id,
    c_1_9_1_r_1,
    c_1_9_1_r_2,
    id,
    revision
) as
    select
        master_id,
        c_1_9_1_r_1,
        c_1_9_1_r_2,
        id,
        revision
    from
        gom_e2br3_c_1_9_1_r;


-- sqlcl_snapshot {"hash":"bdc9f95d42f55789cb3ba696933daadad95bd561","type":"VIEW","name":"VIEW_GOM_E2BR3_C_1_9_1_R","schemaName":"HALO","sxml":""}