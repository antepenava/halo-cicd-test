-- liquibase formatted sql
-- changeset HALO:1764329052020 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_d_9_4_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_d_9_4_r.sql:null:0a6d649e0a0357ffa429153a3ea345d61bbe2201:create

create or replace force editionable view halo.view_gom_e2br3_d_9_4_r (
    master_id,
    d_9_4_r_1a,
    d_9_4_r_1b,
    d_9_4_r_2,
    id,
    revision
) as
    select
        master_id,
        d_9_4_r_1a,
        (
            select
                llt.llt_name
                || ' ('
                || llt.llt_code
                || ')'
            from
                meddra_low_level_term llt
            where
                    llt.llt_code = d_9_4_r_1b
                and llt.meddra_version = (
                    select
                        lv_charval2
                    from
                        gom_lv
                    where
                            lv_refid = 45
                        and lv_charval1 = 'Dictionaries'
                        and lv_charval3 = 'MedDRA version'
                )
                and llt.language_code = 'EN'
        ) d_9_4_r_1b,
        d_9_4_r_2,
        id,
        revision
    from
        gom_e2br3_d_9_4_r;

