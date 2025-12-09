-- liquibase formatted sql
-- changeset HALO:1764329051343 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_gom_e2br3_c_5_1_r.sql
-- sqlcl_snapshot src/database/halo/views/view_gom_e2br3_c_5_1_r.sql:null:fdd48ffbed7b14eab1192cdab81aa0bb6b8fff10:create

create or replace force editionable view halo.view_gom_e2br3_c_5_1_r (
    master_id,
    c_5_1_r_1,
    c_5_1_r_2,
    id,
    revision
) as
    select
        master_id,
        c_5_1_r_1,
        nvl((
            select
                territory
                || ' ('
                || iso2char
                || ')'
            from
                view_territories
            where
                iso2char = c_5_1_r_2
        ), c_5_1_r_2) c_5_1_r_2,
        id,
        revision
    from
        gom_e2br3_c_5_1_r;

