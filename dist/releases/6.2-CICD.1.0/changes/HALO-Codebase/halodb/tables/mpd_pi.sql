-- liquibase formatted sql
-- changeset HALODB:1764329708009 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_pi.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_pi.sql:null:811608b90055bb014c780f3989afd75d7b4036cb:create

create table halodb.mpd_pi (
    product_type_id                number,
    name_variation_type_id         number not null enable,
    halo_code                      varchar2(60 char),
    product_name_variation         varchar2(4000 char) not null enable,
    created_date                   timestamp(6) default current_timestamp,
    nullified_date                 timestamp(6),
    owner_org_id                   number,
    term_type_id                   number,
    created_by                     varchar2(60 char),
    hidden_flag                    number default 0,
    mpd_pi_id                      number default halo.seq_mpd_pi_pk.nextval not null enable,
    updated_date                   timestamp(6),
    sender_local_code              varchar2(4000 char),
    updated_by                     varchar2(60 char),
    nullified_by                   varchar2(60 char),
    mpd_pi_parent_id               number,
    identifiers                    varchar2(4000 char),
    count_prd                      number,
    wf_id                          number,
    last_modified_date             timestamp(6) default current_timestamp,
    product_name_variation_display varchar2(4000 char),
    suppress_coding_flag           number(1, 0),
    mpd_sp_id                      number,
    mpd_substance_id               number,
    mpd_sci_ing_grp_id             number,
    mpd_mp_group_id                number,
    mpd_mp_id                      number,
    mpd_mp_pp_id                   number,
    simhash                        number,
    entity_id                      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    mpd_st_source_id               number,
    mpd_device_id                  number,
    api_modified_date              timestamp(6) generated always as ( greatest(created_date,
                                                                  nvl(updated_date, created_date),
                                                                  nvl(nullified_date, created_date)) ) virtual,
    api_last_modified_date         timestamp(6) generated always as ( greatest(created_date,
                                                                       nvl(updated_date, created_date),
                                                                       nvl(nullified_date, created_date),
                                                                       nvl(last_modified_date, created_date)) ) virtual,
    language_code                  varchar2(5 char)
)
no inmemory;

create unique index halodb.idx_mpd_pi_halo_code_unq on
    halodb.mpd_pi (
        halo_code
    );

create unique index halodb.idx_mpd_pi_pk on
    halodb.mpd_pi (
        mpd_pi_id
    );

alter table halodb.mpd_pi
    add constraint mpd_pi_created_date_nn check ( created_date is not null ) enable;

alter table halodb.mpd_pi
    add constraint mpd_pi_halo_code_unq unique ( halo_code )
        using index halodb.idx_mpd_pi_halo_code_unq enable;

alter table halodb.mpd_pi
    add constraint mpd_pi_pk
        primary key ( mpd_pi_id )
            using index halodb.idx_mpd_pi_pk enable;

alter table halodb.mpd_pi
    add constraint mpd_pi_unq
        unique ( product_type_id,
                 term_type_id,
                 owner_org_id,
                 name_variation_type_id,
                 product_name_variation )
            using index enable;

