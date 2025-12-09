-- liquibase formatted sql
-- changeset HALODB:1764329708214 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_pi_combinations.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_pi_combinations.sql:null:d2bb49d00423b4cf6c15439eb46c5c1a0f4f8540:create

create table halodb.mpd_pi_combinations (
    name_variation_type_id number,
    for_mp                 number(1, 0) default 0,
    for_device             number(1, 0) default 0,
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
    manufacturer           number(1, 0),
    trademark              number(1, 0),
    model                  number(1, 0),
    listing_num            number(1, 0),
    udi                    number(1, 0),
    dev_type               number(1, 0),
    dev_sub_type           number(1, 0),
    dev_identifier         number(1, 0),
    pi_count               number,
    entity_id              number
);

create unique index halodb.idx_mpd_pi_combinations_pk on
    halodb.mpd_pi_combinations (
        entity_id,
        name_variation_type_id
    );

alter table halodb.mpd_pi_combinations
    add constraint mpd_pi_combinations_pk
        primary key ( entity_id,
                      name_variation_type_id )
            using index halodb.idx_mpd_pi_combinations_pk enable;

