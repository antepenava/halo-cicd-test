-- liquibase formatted sql
-- changeset HALO:1764329053129 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_h_3_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_h_3_r.sql:null:09cfcf9299e9cd3d825f1aedf6391e713834edf4:create

create or replace force editionable view halo.view_gom_e2br3_h_3_r (
    master_id,
    h_3_r_1a,
    h_3_r_1b,
    id,
    revision
) as
    select
        master_id,
        h_3_r_1a,
        (
            select
                llt_name
                || ' ('
                || llt_code
                || ')'
            from
                meddra_low_level_term
            where
                    llt_code = h_3_r_1b
                and language_code = 'EN'
                and to_number(meddra_version, '99999999.9') = to_number(h_3_r_1a, '99999999.9')
        ),
        id,
        revision
    from
        gom_e2br3_h_3_r;

