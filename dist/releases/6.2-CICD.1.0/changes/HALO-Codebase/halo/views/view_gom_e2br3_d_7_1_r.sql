-- liquibase formatted sql
-- changeset HALO:1764329051774 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_d_7_1_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_d_7_1_r.sql:null:3b2a50b635bd5b65544212e8ffaac1aaddc83dcf:create

create or replace force editionable view halo.view_gom_e2br3_d_7_1_r (
    master_id,
    d_7_1_r_1a,
    d_7_1_r_1b,
    d_7_1_r_2,
    d_7_1_r_3,
    d_7_1_r_4,
    d_7_1_r_5,
    d_7_1_r_6,
    id,
    revision,
    pt_code,
    llt_code,
    hlt_code,
    hlgt_code,
    soc_code
) as
    select
        master_id,
        d_7_1_r_1a,
        (
            select
                llt_name
                || ' ('
                || llt_code
                || ')'
            from
                meddra_low_level_term
            where
                    llt_code = d_7_1_r_1b
                and to_number(meddra_version, '99999999.9') = to_number(d_7_1_r_1a, '99999999.9')
                and language_code = 'EN'
        )                    d_7_1_r_1b,
        d_7_1_r_2,
        nvl((
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = d_7_1_r_3
        ), d_7_1_r_3)        d_7_1_r_3,
        d_7_1_r_4,
        d_7_1_r_5,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = d_7_1_r_6
        )                    d_7_1_r_6,
        id,
        revision,
        d_7_1_r_1b_pt_code   pt_code,
        d_7_1_r_1b           llt_code,
        d_7_1_r_1b_hlt_code  hlt_code,
        d_7_1_r_1b_hlgt_code hlgt_code,
        d_7_1_r_1b_soc_code  soc_code
    from
        gom_e2br3_d_7_1_r;

