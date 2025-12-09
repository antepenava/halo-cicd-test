-- liquibase formatted sql
-- changeset HALO:1764329051587 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_d_10_7_1_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_d_10_7_1_r.sql:null:baa9ec18778c32d81be9e30998d96bcf2a00b56f:create

create or replace force editionable view halo.view_gom_e2br3_d_10_7_1_r (
    master_id,
    d_10_7_1_r_1a,
    d_10_7_1_r_1b,
    d_10_7_1_r_2,
    d_10_7_1_r_3,
    d_10_7_1_r_4,
    d_10_7_1_r_5,
    id,
    revision,
    pt_code,
    llt_code
) as
    select
        master_id,
        d_10_7_1_r_1a,
        (
            select
                llt_name
                || ' ('
                || llt_code
                || ')'
            from
                meddra_low_level_term
            where
                    llt_code = d_10_7_1_r_1b
                and to_number(meddra_version, '99999999.9') = to_number(d_10_7_1_r_1a, '99999999.9')
                and language_code = 'EN'
        )             d_10_7_1_r_1b,
        d_10_7_1_r_2,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = d_10_7_1_r_3
        )             d_10_7_1_r_3,
        d_10_7_1_r_4,
        d_10_7_1_r_5,
        id,
        revision,
        (
            select
                pt_code
            from
                meddra_low_level_term
            where
                    llt_code = d_10_7_1_r_1b
                and to_number(meddra_version, '99999999.9') = to_number(d_10_7_1_r_1a, '99999999.9')
                and language_code = 'EN'
        )             pt_code,
        d_10_7_1_r_1b llt_code
    from
        gom_e2br3_d_10_7_1_r;

