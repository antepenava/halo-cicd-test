-- liquibase formatted sql
-- changeset HALODB:1764329712497 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_st_source.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_st_source.sql:null:bace71d39e83b249a5592c19f8b38a470c0d85e4:create

create table halodb.mpd_st_source (
    source_name            varchar2(1000 char),
    halo_code              varchar2(60 char) not null disable,
    owner_org_id           number,
    comment_source         varchar2(500 char),
    created_date           timestamp(6) default current_timestamp not null disable,
    created_by             varchar2(60 char),
    replaced_date          timestamp(6),
    nullified_date         timestamp(6),
    deprecated_flag        number,
    sender_local_code      varchar2(60 char),
    nullified_by           varchar2(60 char),
    mpd_st_source_id       number default halo.seq_mpd_st_source_pk.nextval not null disable,
    replaced_by            varchar2(60 char),
    country_iso2_code      varchar2(3 char),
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

create unique index halodb.idx_mpd_st_source_pk on
    halodb.mpd_st_source (
        mpd_st_source_id
    );

alter table halodb.mpd_st_source
    add constraint mpd_st_source_created_date_nn check ( created_date is not null ) disable;

alter table halodb.mpd_st_source
    add constraint mpd_st_source_pk
        primary key ( mpd_st_source_id )
            using index halodb.idx_mpd_st_source_pk enable;

