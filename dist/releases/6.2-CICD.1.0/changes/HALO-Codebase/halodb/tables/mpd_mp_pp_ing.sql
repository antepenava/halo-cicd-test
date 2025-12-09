-- liquibase formatted sql
-- changeset HALODB:1764329707203 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_mp_pp_ing.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_mp_pp_ing.sql:null:e7e1bf998f600cc81c4551f1261f5287f8689b4b:create

create table halodb.mpd_mp_pp_ing (
    mpd_mp_pp_id                number not null disable,
    mpd_substance_id            number,
    halo_code_substance         varchar2(60 char),
    ingredient_role_id          number,
    low_amount_numer_value      number,
    low_amount_numer_prefix_id  number,
    low_amount_numer_unit_id    number,
    low_amount_denom_value      number,
    low_amount_denom_prefix_id  number,
    low_amount_denom_unit_id    number,
    high_amount_numer_value     number,
    high_amount_numer_prefix_id number,
    high_amount_numer_unit_id   number,
    high_amount_denom_value     number,
    high_amount_denom_prefix_id number,
    high_amount_denom_unit_id   number,
    concentration_type_id       number,
    sender_local_code           varchar2(60 char),
    mpd_mp_pp_ing_id            number default halo.seq_mpd_mp_pp_ing_pk.nextval not null disable,
    low_amount_numer_unit       varchar2(60 char),
    low_amount_denom_unit       varchar2(60 char),
    high_amount_numer_unit      varchar2(60 char),
    high_amount_denom_unit      varchar2(60 char),
    last_modified_date          timestamp(6) default current_timestamp,
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable
);

create unique index halodb.idx_mpd_mp_pp_ing_pk on
    halodb.mpd_mp_pp_ing (
        mpd_mp_pp_ing_id
    );

alter table halodb.mpd_mp_pp_ing
    add constraint mpd_mp_pp_ing_pk
        primary key ( mpd_mp_pp_ing_id )
            using index halodb.idx_mpd_mp_pp_ing_pk enable;

alter table halodb.mpd_mp_pp_ing add constraint unq_mpd_mp_pp_ing unique ( mpd_mp_pp_id,
                                                                           halo_code_substance ) disable;

