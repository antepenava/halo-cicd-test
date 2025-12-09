-- liquibase formatted sql
-- changeset HALODB:1764329712808 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_substance.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_substance.sql:null:b87150e26a237fcf20a8fc6055b11a302619014a:create

create table halodb.mpd_substance (
    term_type_id             number,
    halo_code                varchar2(60 char) not null disable,
    owner_org_id             number,
    cas_number               varchar2(15 char),
    molecular_formula        varchar2(500 char),
    comment_substance        varchar2(500 char),
    classification           number,
    cbd                      clob,
    created_date             timestamp(6) default current_timestamp not null disable,
    created_by               varchar2(60 char),
    replaced_date            timestamp(6),
    nullified_date           timestamp(6),
    deprecated_flag          number,
    sender_local_code        varchar2(60 char),
    nullified_by             varchar2(60 char),
    mpd_substance_id         number default halo.seq_mpd_substance_pk.nextval not null disable,
    mpd_st_source_id         number,
    replaced_by              varchar2(60 char),
    mpd_pi_id                number,
    mpd_sp_id                number,
    name_variation_type_id   number,
    substance_preferred_name varchar2(1500 char),
    last_modified_date       timestamp(6) not null disable,
    suppress_coding_flag     number(1, 0),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable,
    product_type_id          number,
    api_modified_date        timestamp(6) generated always as ( greatest(created_date,
                                                                  nvl(nullified_date, created_date)) ) virtual,
    api_last_modified_date   timestamp(6) generated always as ( greatest(created_date,
                                                                       nvl(nullified_date, created_date),
                                                                       nvl(last_modified_date, created_date)) ) virtual
)
no inmemory;

create unique index halodb.idx_mpd_substance_pk on
    halodb.mpd_substance (
        mpd_substance_id
    );

alter table halodb.mpd_substance
    add constraint mpd_substance_created_date_nn check ( created_date is not null ) disable;

alter table halodb.mpd_substance
    add constraint mpd_substance_pk
        primary key ( mpd_substance_id )
            using index halodb.idx_mpd_substance_pk enable;

