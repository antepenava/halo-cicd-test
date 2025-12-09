create or replace force editionable view halo.view_gom_e2br3_g_k_2_3_r (
    master_id,
    id,
    revision,
    g_k_2_3_r_1,
    g_k_2_3_r_3a,
    g_k_2_3_r_3b,
    product_id
) as
    select
        master_id,
        id,
        revision,
        g_k_2_3_r_1,
        g_k_2_3_r_3a,
        (
            select
                display
            from
                gom_ucum_units
            where
                    strength_unit = 1
                and code = g_k_2_3_r_3b
        ) g_k_2_3_r_3b,
        product_id
    from
        gom_e2br3_g_k_2_3_r;


-- sqlcl_snapshot {"hash":"459ac9dad0bb4fa1a26c0c02b5d05aef43f8fc99","type":"VIEW","name":"VIEW_GOM_E2BR3_G_K_2_3_R","schemaName":"HALO","sxml":""}