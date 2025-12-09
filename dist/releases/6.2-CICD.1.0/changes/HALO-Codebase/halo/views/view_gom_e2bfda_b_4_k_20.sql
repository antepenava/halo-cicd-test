-- liquibase formatted sql
-- changeset HALO:1764329050692 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2bfda_b_4_k_20.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2bfda_b_4_k_20.sql:null:630ec0de946d292d6082f544cbd82d1b9065efe0:create

create or replace force editionable view halo.view_gom_e2bfda_b_4_k_20 (
    id,
    product_id,
    master_id,
    revision,
    b_4_k_2_4_fda_1a,
    b_4_k_2_4_fda_1b,
    b_4_k_2_fda_5,
    b_4_k_2_6_fda_1a,
    b_4_k_2_6_fda_1b,
    b_4_k_20_fda_1,
    b_4_k_20_fda_2,
    b_4_k_20_fda_3,
    b_4_k_20_fda_4a,
    b_4_k_20_fda_4b,
    b_4_k_20_fda_4c,
    b_4_k_20_fda_4d,
    b_4_k_20_fda_4e,
    b_4_k_20_fda_5,
    b_4_k_20_fda_6,
    b_4_k_20_fda_7,
    b_4_k_20_fda_8,
    b_4_k_20_fda_9a,
    b_4_k_20_fda_9b,
    b_4_k_20_fda_10a,
    b_4_k_20_fda_10b,
    b_4_k_20_fda_11a,
    b_4_k_20_fda_11b,
    b_4_k_20_fda_12,
    b_4_k_20_fda_13a,
    b_4_k_20_fda_13b,
    b_4_k_20_fda_14_1a,
    b_4_k_20_fda_14_1b,
    b_4_k_20_fda_14_1c,
    b_4_k_20_fda_14_1d,
    b_4_k_20_fda_14_1e,
    b_4_k_20_fda_14_1f,
    b_4_k_20_fda_14_1g,
    b_4_k_20_fda_14_1h,
    b_4_k_20_fda_14_1i,
    b_4_k_20_fda_15,
    b_4_k_20_fda_17,
    b_4_k_20_fda_18_1a,
    b_4_k_20_fda_18_1b,
    b_4_k_20_fda_18_1c,
    b_4_k_20_fda_18_1d,
    b_4_k_20_fda_19_1a,
    b_4_k_20_fda_19_1b,
    b_4_k_20_fda_20
) as
    select
        id,
        product_id,
        master_id,
        revision,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 600
                and lv_charval1 = b_4_k_2_4_fda_1a
        )            b_4_k_2_4_fda_1a,
        b_4_k_2_4_fda_1b,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 601
                and lv_charval1 = b_4_k_2_fda_5
        )            b_4_k_2_fda_5,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 600
                and lv_charval1 = b_4_k_2_6_fda_1a
        )            b_4_k_2_6_fda_1a,
        b_4_k_2_6_fda_1b,
        b_4_k_20_fda_1,
        b_4_k_20_fda_2,
        (
            select
                lv_charval1
                || ' ('
                || lv_charval2
                || ')'
            from
                gom_lv
            where
                    lv_refid = 602
                and lv_charval1 = b_4_k_20_fda_3
        )            b_4_k_20_fda_3,
        b_4_k_20_fda_4a,
        b_4_k_20_fda_4b,
        b_4_k_20_fda_4c,
        b_4_k_20_fda_4d,
        b_4_k_20_fda_4e,
        b_4_k_20_fda_5,
        b_4_k_20_fda_6,
        b_4_k_20_fda_7,
        b_4_k_20_fda_8,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 600
                and lv_charval1 = b_4_k_20_fda_9a
        )            b_4_k_20_fda_9a,
        b_4_k_20_fda_9b,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 600
                and lv_charval1 = b_4_k_20_fda_10a
        )            b_4_k_20_fda_10a,
        b_4_k_20_fda_10b,
        b_4_k_20_fda_11a,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 508
                and lv_charval3 = b_4_k_20_fda_11b
        )            b_4_k_20_fda_11b,
        decode(b_4_k_20_fda_12, 1, 'Yes', 0, 'No',
               null) b_4_k_20_fda_12,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 600
                and lv_charval1 = b_4_k_20_fda_13a
        )            b_4_k_20_fda_13a,
        b_4_k_20_fda_13b,
        decode(b_4_k_20_fda_14_1a, 1, 'Yes', 0, 'No',
               null) b_4_k_20_fda_14_1a,
        decode(b_4_k_20_fda_14_1b, 1, 'Yes', 0, 'No',
               null) b_4_k_20_fda_14_1b,
        decode(b_4_k_20_fda_14_1c, 1, 'Yes', 0, 'No',
               null) b_4_k_20_fda_14_1c,
        decode(b_4_k_20_fda_14_1d, 1, 'Yes', 0, 'No',
               null) b_4_k_20_fda_14_1d,
        decode(b_4_k_20_fda_14_1e, 1, 'Yes', 0, 'No',
               null) b_4_k_20_fda_14_1e,
        decode(b_4_k_20_fda_14_1f, 1, 'Yes', 0, 'No',
               null) b_4_k_20_fda_14_1f,
        decode(b_4_k_20_fda_14_1g, 1, 'Yes', 0, 'No',
               null) b_4_k_20_fda_14_1g,
        decode(b_4_k_20_fda_14_1h, 1, 'Yes', 0, 'No',
               null) b_4_k_20_fda_14_1h,
        b_4_k_20_fda_14_1i,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 603
                and lv_charval1 = b_4_k_20_fda_15
        )            b_4_k_20_fda_15,
        decode(b_4_k_20_fda_17, 1, 'Yes', 0, 'No',
               null) b_4_k_20_fda_17,
        decode(b_4_k_20_fda_18_1a, 1, 'Yes', 0, 'No',
               null) b_4_k_20_fda_18_1a,
        decode(b_4_k_20_fda_18_1b, 1, 'Yes', 0, 'No',
               null) b_4_k_20_fda_18_1b,
        decode(b_4_k_20_fda_18_1c, 1, 'Yes', 0, 'No',
               null) b_4_k_20_fda_18_1c,
        decode(b_4_k_20_fda_18_1d, 1, 'Yes', 0, 'No',
               null) b_4_k_20_fda_18_1d,
        b_4_k_20_fda_19_1a,
        b_4_k_20_fda_19_1b,
        b_4_k_20_fda_20
    from
        gom_e2bfda_b_4_k_20;

