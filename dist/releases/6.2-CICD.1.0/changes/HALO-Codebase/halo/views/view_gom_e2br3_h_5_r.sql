-- liquibase formatted sql
-- changeset HALO:1764329053201 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_h_5_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_h_5_r.sql:null:a66d1a768197b0b178a9cdfb897f8a2e20bdf8ca:create

create or replace force editionable view halo.view_gom_e2br3_h_5_r (
    master_id,
    h_5_r_1a,
    h_5_r_1b,
    id,
    revision
) as
    select
        master_id,
        h_5_r_1a,
        (
            select
                language
                || ' ('
                || iso2
                || ')'
            from
                view_languages
            where
                iso2 = h_5_r_1b
        ) h_5_r_1b,
        id,
        revision
    from
        gom_e2br3_h_5_r;

