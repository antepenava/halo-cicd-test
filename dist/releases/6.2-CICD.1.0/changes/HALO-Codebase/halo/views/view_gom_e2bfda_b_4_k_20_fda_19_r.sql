-- liquibase formatted sql
-- changeset HALO:1764329050765 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2bfda_b_4_k_20_fda_19_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2bfda_b_4_k_20_fda_19_r.sql:null:dcd27136f5e4399ce8110317851481af28e6c85c:create

create or replace force editionable view halo.view_gom_e2bfda_b_4_k_20_fda_19_r (
    master_id,
    id,
    product_id,
    revision,
    b_4_k_20_fda_19_1a,
    b_4_k_20_fda_19_1b
) as
    select
        master_id,
        id,
        product_id,
        revision,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 604
                and lv_charval1 = b_4_k_20_fda_19_1a
        ) b_4_k_20_fda_19_1a,
        (
            select
                nvl(
                    nvl(lv_charval3, lv_charval2),
                    lv_charval1
                )
                || ' ('
                || lv_numval1
                || ')'
            from
                gom_lv
            where
                    lv_refid = 605
                and lv_numval1 = b_4_k_20_fda_19_1b
        ) b_4_k_20_fda_19_1b
    from
        gom_e2bfda_b_4_k_20_fda_19_r;

