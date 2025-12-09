-- liquibase formatted sql
-- changeset HALODB:1764329711643 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_st_atc.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_st_atc.sql:null:f01525a24ee0ef6ab5cd1fae05cae51db13dcea7:create

create table halodb.mpd_st_atc (
    term_type_id           number,
    atc_code               varchar2(60 char) not null disable,
    atc_level              number,
    atc_code_desc          varchar2(200 char),
    version_date           varchar2(14 char),
    owner_org_id           number,
    comment_atccode        varchar2(500 char),
    created_date           timestamp(6) default current_timestamp not null disable,
    created_by             varchar2(60 char),
    replaced_date          timestamp(6),
    nullified_date         timestamp(6),
    deprecated_flag        number,
    sender_local_code      varchar2(60 char),
    nullified_by           varchar2(60 char),
    mpd_st_atc_id          number default halo.seq_mpd_st_atc_pk.nextval not null disable,
    mpd_st_source_id       number,
    replaced_by            varchar2(60 char),
    parent_mpd_st_atc_id   number,
    last_modified_date     timestamp(6) default current_timestamp not null disable,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable,
    api_modified_date      timestamp(6) generated always as ( greatest(created_date,
                                                                  nvl(nullified_date, created_date)) ) virtual,
    api_last_modified_date timestamp(6) generated always as ( greatest(created_date,
                                                                       nvl(nullified_date, created_date),
                                                                       nvl(last_modified_date, created_date)) ) virtual
)
no inmemory
    parallel;

create unique index halodb.idx_mpd_st_atc_pk on
    halodb.mpd_st_atc (
        mpd_st_atc_id
    );

alter table halodb.mpd_st_atc
    add constraint mpd_st_atc_created_date_nn check ( created_date is not null ) disable;

alter table halodb.mpd_st_atc
    add constraint mpd_st_atc_pk
        primary key ( mpd_st_atc_id )
            using index halodb.idx_mpd_st_atc_pk enable;

