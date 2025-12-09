-- liquibase formatted sql
-- changeset HALO:1764329050923 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_c.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_c.sql:null:9c8571d64e47114549a4fb3ad228f1ab389f5f3a:create

create or replace force editionable view halo.view_gom_e2br3_c (
    master_id,
    c_1_1,
    c_1_2,
    c_1_3,
    c_1_4,
    c_1_5,
    c_1_6_1,
    c_1_7,
    c_1_8_1,
    c_1_8_2,
    c_1_9_1,
    c_1_11_1,
    c_1_11_2,
    c_3_1,
    c_3_2,
    c_3_3_1,
    c_3_3_2,
    c_3_3_3,
    c_3_3_4,
    c_3_3_5,
    c_3_4_1,
    c_3_4_2,
    c_3_4_3,
    c_3_4_4,
    c_3_4_5,
    c_3_4_6,
    c_3_4_7,
    c_3_4_8,
    c_5_2,
    c_5_3,
    c_5_4,
    id,
    revision,
    c_1_6_1_r_1,
    c_1_6_1_r_2,
    study_arm,
    c_3_2_sender,
    study_id,
    central_receipt_date
) as
    select
        master_id,
        c_1_1,
        c_1_2,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 500
                and lv_numval1 = c_1_3
        )                                       c_1_3,
        c_1_4,
        c_1_5,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = c_1_6_1
        )                                       c_1_6_1,
        (
            select
                lv_charval2
            from
                ( (
                    select
                        lv_charval2,
                        lv_charval1
                    from
                        gom_lv
                    where
                        lv_refid = 607
                    union all
                    select
                        lv_charval2,
                        lv_charval1
                    from
                        gom_lv
                    where
                        lv_refid = 502
                    union all
                    select
                        lv_charval2,
                        lv_charval1
                    from
                        gom_lv
                    where
                            lv_refid = 501
                        and lv_charval1 = 'NI'
                ) )
            where
                lv_charval1 = c_1_7
        )                                       c_1_7,
        c_1_8_1,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 503
                and lv_numval1 = c_1_8_2
        )                                       c_1_8_2,
        decode(c_1_9_1, 'true', 'yes', c_1_9_1) c_1_9_1,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 504
                and lv_numval1 = c_1_11_1
        )                                       c_1_11_1,
        c_1_11_2,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 505
                and lv_numval1 = c_3_1
        )                                       c_3_1,
        c_3_2,
        c_3_3_1,
        c_3_3_2,
        c_3_3_3,
        c_3_3_4,
        c_3_3_5,
        c_3_4_1,
        c_3_4_2,
        c_3_4_3,
        c_3_4_4,
        (
            select
                territory
                || ' ('
                || iso2char
                || ')'
            from
                view_territories
            where
                iso2char = c_3_4_5
        )                                       c_3_4_5,
        c_3_4_6,
        c_3_4_7,
        c_3_4_8,
        c_5_2,
        c_5_3,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 506
                and lv_numval1 = c_5_4
        )                                       c_5_4,
        id,
        revision,
        c_1_6_1_r_1,
        c_1_6_1_r_2,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 102573
                and lv_numval1 = study_arm
        )                                       study_arm,
        c_3_2                                   c_3_2_sender,
        study_id,
        central_receipt_date
    from
        gom_e2br3_c;

