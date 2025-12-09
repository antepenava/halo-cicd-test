-- liquibase formatted sql
-- changeset HALO:1764329051682 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_d_10_8_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_d_10_8_r.sql:null:365cf4336de56e9d3056a0cff64dafbd42dae36e:create

create or replace force editionable view halo.view_gom_e2br3_d_10_8_r (
    master_id,
    d_10_8_r_1,
    d_10_8_r_2a,
    d_10_8_r_2b,
    d_10_8_r_3a,
    d_10_8_r_3b,
    d_10_8_r_4,
    d_10_8_r_5,
    d_10_8_r_6a,
    d_10_8_r_6b,
    d_10_8_r_7a,
    d_10_8_r_7b,
    id,
    revision
) as
    select
        master_id,
        d_10_8_r_1,
        d_10_8_r_2a,
        d_10_8_r_2b,
        d_10_8_r_3a,
        d_10_8_r_3b,
        d_10_8_r_4,
        d_10_8_r_5,
        d_10_8_r_6a,
        (
            select
                llt_name
                || ' ('
                || llt_code
                || ')'
            from
                meddra_low_level_term
            where
                    llt_code = d_10_8_r_6b
                and to_number(meddra_version, '99999999.9') = to_number(d_10_8_r_6a, '99999999.9')
                and language_code = 'EN'
        ) d_10_8_r_6b,
        d_10_8_r_7a,
        (
            select
                llt_name
                || ' ('
                || llt_code
                || ')'
            from
                meddra_low_level_term
            where
                    llt_code = d_10_8_r_7b
                and to_number(meddra_version, '99999999.9') = to_number(d_10_8_r_7a, '99999999.9')
                and language_code = 'EN'
        ) d_10_8_r_7b,
        id,
        revision
    from
        gom_e2br3_d_10_8_r;

