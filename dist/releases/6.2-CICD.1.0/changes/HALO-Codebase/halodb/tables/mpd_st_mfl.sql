-- liquibase formatted sql
-- changeset HALODB:1764329711999 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_st_mfl.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_st_mfl.sql:null:3d8ba7bcea436cf9fb58c0c58273d745e89b58bf:create

create table halodb.mpd_st_mfl (
    halo_code              varchar2(60 char) not null enable,
    owner_org_id           number,
    comment_mfl            varchar2(500 char),
    company_name           varchar2(100 char),
    department             varchar2(100 char),
    building               varchar2(100 char),
    street                 varchar2(100 char),
    city                   varchar2(35 char),
    state                  varchar2(40 char),
    postcode               varchar2(15 char),
    created_date           timestamp(6) default current_timestamp not null enable,
    created_by             varchar2(60 char),
    replaced_date          timestamp(6),
    nullified_date         timestamp(6),
    deprecated_flag        number,
    sender_local_code      varchar2(60 char),
    nullified_by           varchar2(60 char),
    mpd_st_mfl_id          number default halo.seq_mpd_st_mfl_pk.nextval not null enable,
    country_iso2_code      varchar2(2 char),
    replaced_by            varchar2(60 char),
    mpd_st_source_id       number,
    last_modified_date     timestamp(6) default current_timestamp not null enable,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    api_modified_date      timestamp(6) generated always as ( greatest(created_date,
                                                                  nvl(nullified_date, created_date)) ) virtual,
    api_last_modified_date timestamp(6) generated always as ( greatest(created_date,
                                                                       nvl(nullified_date, created_date),
                                                                       nvl(last_modified_date, created_date)) ) virtual
);

create unique index halodb.pk_mpd_st_mfl on
    halodb.mpd_st_mfl (
        mpd_st_mfl_id
    );

alter table halodb.mpd_st_mfl
    add constraint mpd_st_mfl_created_date_nn check ( created_date is not null ) enable;

alter table halodb.mpd_st_mfl
    add constraint pk_mpd_st_mfl
        primary key ( mpd_st_mfl_id )
            using index halodb.pk_mpd_st_mfl enable;

