-- liquibase formatted sql
-- changeset HALO:1764329052310 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_f_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_f_r.sql:null:a2492fcb88d048f7e68e8e58e47702c6927d5f77:create

create or replace force editionable view halo.view_gom_e2br3_f_r (
    master_id,
    f_r_1,
    f_r_2_1,
    f_r_2_2a,
    f_r_2_2b,
    f_r_3_1,
    f_r_3_2,
    f_r_3_3,
    f_r_3_4,
    f_r_4,
    f_r_4_unit,
    f_r_5,
    f_r_5_unit,
    f_r_6,
    f_r_7,
    id,
    revision
) as
    select
        master_id,
        f_r_1,
        f_r_2_1,
        f_r_2_2a,
        (
            select
                llt_name
                || ' ('
                || llt_code
                || ')'
            from
                meddra_low_level_term
            where
                    llt_code = f_r_2_2b
                and to_number(meddra_version, '99999999.9') = to_number(f_r_2_2a, '99999999.9')
                and language_code = 'EN'
        ) f_r_2_2b,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 512
                and lv_numval1 = f_r_3_1
        ) f_r_3_1,
        f_r_3_2,
        (
            select
                display
            from
                gom_ucum_units
            where
                    labtest_unit = 1
                and code = f_r_3_3
        ) f_r_3_3,
        f_r_3_4,
        f_r_4,
        f_r_4_unit,
        f_r_5,
        f_r_5_unit,
        f_r_6,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = f_r_7
        ) f_r_7,
        id,
        revision
    from
        gom_e2br3_f_r;

