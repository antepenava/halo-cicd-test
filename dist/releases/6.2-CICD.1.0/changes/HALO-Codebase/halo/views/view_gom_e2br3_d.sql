-- liquibase formatted sql
-- changeset HALO:1764329051481 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_d.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_d.sql:null:d0c1cc2bd030f15f69171b2eda10cb7d73623478:create

create or replace force editionable view halo.view_gom_e2br3_d (
    id,
    master_id,
    revision,
    d_2_1,
    d_2_2a,
    d_2_2b,
    d_2_2_1a,
    d_2_2_1b,
    d_2_3,
    d_3,
    d_4,
    d_5,
    d_6,
    d_7_2,
    d_7_3,
    d_9_1,
    d_9_3,
    d_1,
    d_1_1_1,
    d_1_1_2,
    d_1_1_3,
    d_1_1_4,
    d_10_1,
    d_10_2_1,
    d_10_2_2a,
    d_10_2_2b,
    d_10_3,
    d_10_4,
    d_10_5,
    d_10_6,
    d_10_7_2,
    patient_socialsec_number,
    incision_site,
    imdrf_missing_code_health_effect
) as
    select
        id,
        master_id,
        revision,
        d_2_1,
        d_2_2a,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 508
                and lv_charval1 = d_2_2b
        )           d_2_2b,
        d_2_2_1a,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 509
                and lv_charval1 = d_2_2_1b
        )           d_2_2_1b,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 510
                and lv_numval1 = d_2_3
        )           d_2_3,
        d_3,
        d_4,
        nvl((
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 511
                and to_char(lv_numval1) = d_5
        ),
            d_5)    d_5,
        d_6,
        d_7_2,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = d_7_3
        )           d_7_3,
        d_9_1,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = d_9_3
        )           d_9_3,
        d_1,
        d_1_1_1,
        d_1_1_2,
        d_1_1_3,
        d_1_1_4,
        d_10_1,
        d_10_2_1,
        d_10_2_2a,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 508
                and lv_charval2 in ( 'Years', 'Decades' )
                and lv_charval1 = d_10_2_2b
        )           d_10_2_2b,
        d_10_3,
        d_10_4,
        d_10_5,
        nvl((
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 511
                and to_char(lv_numval1) = d_10_6
        ),
            d_10_6) d_10_6,
        d_10_7_2,
        patient_socialsec_number,
        incision_site,
        imdrf_missing_code_health_effect
    from
        gom_e2br3_d;

