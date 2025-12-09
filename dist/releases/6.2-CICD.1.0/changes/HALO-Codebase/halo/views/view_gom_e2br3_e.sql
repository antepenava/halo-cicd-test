-- liquibase formatted sql
-- changeset HALO:1764329052212 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_e.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_e.sql:null:d5851bf277794d8d9b3df4cf4c770e31d1dfceee:create

create or replace force editionable view halo.view_gom_e2br3_e (
    master_id,
    e_i_1_1a,
    e_i_1_1b,
    e_i_1_2,
    e_i_2_1a,
    e_i_2_1b,
    e_i_3_1,
    e_i_3_2a,
    e_i_3_2b,
    e_i_3_2c,
    e_i_3_2d,
    e_i_3_2e,
    e_i_3_2f,
    e_i_4,
    e_i_5,
    e_i_6a,
    e_i_6b,
    e_i_7,
    e_i_8,
    e_i_9,
    id,
    revision,
    e_i_2_1b_soc,
    e_i_2_1b_pt,
    e_i_intensity,
    e_i_onset_latency,
    llt_code,
    pt_code,
    hlt_code,
    hlgt_code,
    e_i_7_r3_display_value,
    soc_code,
    alert_term,
    always_serious_term,
    seq_num,
    sort_order
) as
    select
        master_id,
        e_i_1_1a,
        (
            select
                language
                || ' ('
                || iso2
                || ')'
            from
                view_languages
            where
                iso2 = e_i_1_1b
        )                                           e_i_1_1b,
        e_i_1_2,
        e_i_2_1a,
        (
            select
                llt.llt_name
            from
                meddra_low_level_term llt
            where
                    llt.llt_code = e.e_i_2_1b
                and to_char((
                    select
                        lv_charval2
                    from
                        gom_lv
                    where
                            lv_refid = 45
                        and lv_charval1 = 'Dictionaries'
                        and lv_charval3 = 'MedDRA version'
                )) = trim(to_char(llt.meddra_version))
                and llt.language_code = 'EN'
        )                                           e_i_2_1b,   -- Checked  
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 518
                and lv_numval1 = e_i_3_1
        )                                           e_i_3_1,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = e_i_3_2a
        )                                           e_i_3_2a,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = e_i_3_2b
        )                                           e_i_3_2b,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = e_i_3_2c
        )                                           e_i_3_2c,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = e_i_3_2d
        )                                           e_i_3_2d,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = e_i_3_2e
        )                                           e_i_3_2e,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = e_i_3_2f
        )                                           e_i_3_2f,
        e_i_4,
        e_i_5,
        e_i_6a,
        e_i_6b,
        (
            select
                lv_charval1
            from
                gom_lv
            where
                    lv_refid = 519
                and lv_numval1 = e_i_7
        )                                           e_i_7,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 502
                and lv_charval1 = e_i_8
        )                                           e_i_8,
        (
            select
                territory
                || ' ('
                || iso2char
                || ')'
            from
                view_territories
            where
                iso2char = e_i_9
        )                                           e_i_9,
        id,
        revision,
        (
            select
                soc.soc_name
            from
                meddra_soc_term soc
            where
                    soc.soc_code = e.e_i_2_1b_soc_code
                and to_char((
                    select
                        lv_charval2
                    from
                        gom_lv
                    where
                            lv_refid = 45
                        and lv_charval1 = 'Dictionaries'
                        and lv_charval3 = 'MedDRA version'
                )) = trim(to_char(soc.meddra_version))
                and soc.language_code = 'EN'
        )                                           e_i_2_1b_soc,   -- Checked 
        (
            select
                pt.pt_name
            from
                meddra_pref_term pt
            where
                    pt.pt_code = e.e_i_2_1b_pt_code
                and to_char((
                    select
                        lv_charval2
                    from
                        gom_lv
                    where
                            lv_refid = 45
                        and lv_charval1 = 'Dictionaries'
                        and lv_charval3 = 'MedDRA version'
                )) = trim(to_char(pt.meddra_version))
                and pt.language_code = 'EN'
        )                                           e_i_2_1b_pt,   -- Checked
        e_i_intensity,
        e_i_onset_latency,
        e_i_2_1b                                    llt_code,
        e_i_2_1b_pt_code                            pt_code,
        e_i_2_1b_hlt_code                           hlt_code,
        e_i_2_1b_hlgt_code                          hlgt_code,
        (
            select
                lv_charval2
            from
                gom_lv
            where
                    lv_refid = 519
                and lv_numval1 = e_i_7
        )                                           e_i_7_r3_display_value,
        e_i_2_1b_soc_code                           soc_code,
        decode(alert_term, 1, 'Yes', 'No')          alert_term,
        decode(always_serious_term, 1, 'Yes', 'No') always_serious_term,
        seq_num,
        sort_order
    from
        gom_e2br3_e e;

