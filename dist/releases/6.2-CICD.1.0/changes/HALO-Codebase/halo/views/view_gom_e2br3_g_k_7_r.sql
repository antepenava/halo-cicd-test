-- liquibase formatted sql
-- changeset HALO:1764329052674 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_g_k_7_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_g_k_7_r.sql:null:5ab1ca481a19ed450a11d82fb68ee18ba2b0cfb0:create

create or replace force editionable view halo.view_gom_e2br3_g_k_7_r (
    master_id,
    g_k_7_r_1,
    g_k_7_r_2a,
    g_k_7_r_2b,
    id,
    product_id,
    revision
) as
    select
        master_id,
        g_k_7_r_1,
        g_k_7_r_2a,
        (
            select
                llt_name
                || ' ('
                || llt_code
                || ')'
            from
                meddra_low_level_term
            where
                    llt_code = g_k_7_r_2b
                and to_number(meddra_version, '99999999.9') = to_number(g_k_7_r_2a, '99999999.9')
                and language_code = 'EN'
        ) g_k_7_r_2b,
        id,
        product_id,
        revision
    from
        gom_e2br3_g_k_7_r;

