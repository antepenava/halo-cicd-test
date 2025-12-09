-- liquibase formatted sql
-- changeset HALODB:1764329708328 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_pi_combinations_bak_2023_09_29.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_pi_combinations_bak_2023_09_29.sql:null:568d57b4e4d3be023c969d4de3e193385146bb4b:create

create table halodb.mpd_pi_combinations_bak_2023_09_29 (
    name_variation_type_id number,
    product_company_name   number(1, 0),
    master_title           number(1, 0),
    trademark_name_part    number(1, 0),
    invented_name_part     number(1, 0),
    child_name             number(1, 0),
    product_generic_name   number(1, 0),
    product_short_name     number(1, 0),
    product_other_name     number(1, 0),
    scientific_name_part   number(1, 0),
    formulation_part       number(1, 0),
    device_part            number(1, 0),
    strength_part          number(1, 0),
    pharm_form_part        number(1, 0),
    pi_count               number,
    entity_id              number
);

