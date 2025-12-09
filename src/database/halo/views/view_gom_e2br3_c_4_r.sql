create or replace force editionable view halo.view_gom_e2br3_c_4_r (
    master_id,
    c_4_r_1,
    c_4_r_2,
    id,
    revision
) as
    select
        master_id,
        c_4_r_1,
        c_4_r_2,
        id,
        revision
    from
        gom_e2br3_c_4_r;


-- sqlcl_snapshot {"hash":"05366b18769197c3e6b1cf1aba5d99de2c54c5e0","type":"VIEW","name":"VIEW_GOM_E2BR3_C_4_R","schemaName":"HALO","sxml":""}