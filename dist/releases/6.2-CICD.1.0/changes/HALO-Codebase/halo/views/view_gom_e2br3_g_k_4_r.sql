-- liquibase formatted sql
-- changeset HALO:1764329052593 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_g_k_4_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_g_k_4_r.sql:null:2e32968c5b99ada42b73dea8e82494b751812943:create

create or replace force editionable view halo.view_gom_e2br3_g_k_4_r (
    master_id,
    g_k_4_r_1a,
    g_k_4_r_1b,
    g_k_4_r_2,
    g_k_4_r_3,
    g_k_4_r_4,
    g_k_4_r_5,
    g_k_4_r_6a,
    g_k_4_r_6b,
    g_k_4_r_7,
    g_k_4_r_8,
    g_k_4_r_9_1,
    g_k_4_r_10_1,
    g_k_4_r_11_1,
    g_k_4_r_10_1_codelist,
    g_k_4_r_11_1_codelist,
    id,
    product_id,
    revision
) as
    select
        master_id,
        g_k_4_r_1a,
        (
            select
                display
            from
                gom_ucum_units
            where
                    dose_unit = 1
                and code = g_k_4_r_1b
        ) g_k_4_r_1b,
        g_k_4_r_2,
        g_k_4_r_3,
        g_k_4_r_4,
        g_k_4_r_5,
        g_k_4_r_6a,
        g_k_4_r_6b,
        g_k_4_r_7,
        g_k_4_r_8,
        g_k_4_r_9_1,
        g_k_4_r_10_1,
        g_k_4_r_11_1,
        (
            select
                admin_route_name
            from
                vw_st_admin_route
            where
                mpd_st_admin_route_id = g_k_4_r_10_1_codelist
        ) g_k_4_r_10_1_codelist,
        (
            select
                admin_route_name
            from
                vw_st_admin_route
            where
                mpd_st_admin_route_id = g_k_4_r_11_1_codelist
        ) g_k_4_r_11_1_codelist,
        id,
        product_id,
        revision
    from
        gom_e2br3_g_k_4_r;

