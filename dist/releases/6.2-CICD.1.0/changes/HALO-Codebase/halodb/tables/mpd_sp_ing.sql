-- liquibase formatted sql
-- changeset HALODB:1764329710525 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_sp_ing.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_sp_ing.sql:null:7c3fbf8447e7ce5b124acf6592bd422ac05df66d:create

create table halodb.mpd_sp_ing (
    mpd_sp_id                   number not null enable,
    halo_code_sp                varchar2(60 char),
    mpd_substance_id            number not null enable,
    halo_code_substance         varchar2(60 char),
    ingredient_role_id          number,
    low_amount_numer_value      number,
    low_amount_denom_value      number,
    high_amount_numer_value     number,
    high_amount_denom_value     number,
    concentration_type_id       number,
    low_amount_numer_prefix_id  number,
    low_amount_numer_unit_id    number,
    low_amount_denom_prefix_id  number,
    low_amount_denom_unit_id    number,
    high_amount_numer_prefix_id number,
    high_amount_numer_unit_id   number,
    high_amount_denom_prefix_id number,
    high_amount_denom_unit_id   number,
    sender_local_code           varchar2(60 char),
    mpd_sp_ing_id               number default halo.seq_mpd_sp_ing_pk.nextval not null enable,
    last_modified_date          timestamp(6) default current_timestamp not null enable,
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    cache;

alter table halodb.mpd_sp_ing
    add constraint pk_mpd_sp_ing primary key ( mpd_sp_ing_id )
        using index enable;

alter table halodb.mpd_sp_ing
    add constraint unq_mpd_sp_ing_sp_id_substance unique ( mpd_sp_id,
                                                           halo_code_substance )
        using index enable;

