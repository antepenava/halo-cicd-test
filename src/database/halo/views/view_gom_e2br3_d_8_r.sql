create or replace force editionable view halo.view_gom_e2br3_d_8_r (
    master_id,
    d_8_r_1,
    d_8_r_2a,
    d_8_r_2b,
    d_8_r_3a,
    d_8_r_3b,
    d_8_r_4,
    d_8_r_5,
    d_8_r_6a,
    d_8_r_6b,
    d_8_r_7a,
    d_8_r_7b,
    id,
    revision
) as
    select
        master_id,
        d_8_r_1,
        d_8_r_2a,
        d_8_r_2b,
        d_8_r_3a,
        d_8_r_3b,
        d_8_r_4,
        d_8_r_5,
        d_8_r_6a,
        (
            select
                llt_name
                || ' ('
                || llt_code
                || ')'
            from
                meddra_low_level_term
            where
                    llt_code = d_8_r_6b
                and to_number(meddra_version, '99999999.9') = to_number(d_8_r_6a, '99999999.9')
                and language_code = 'EN'
        ) d_8_r_6b,
        d_8_r_7a,
        (
            select
                llt_name
                || ' ('
                || llt_code
                || ')'
            from
                meddra_low_level_term
            where
                    llt_code = d_8_r_7b
                and to_number(meddra_version, '99999999.9') = to_number(d_8_r_7a, '99999999.9')
                and language_code = 'EN'
        ) d_8_r_7b,
        id,
        revision
    from
        gom_e2br3_d_8_r;


-- sqlcl_snapshot {"hash":"7f07dc78e91d0685bdda9113f2b22d00c18ccd70","type":"VIEW","name":"VIEW_GOM_E2BR3_D_8_R","schemaName":"HALO","sxml":""}