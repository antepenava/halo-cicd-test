-- liquibase formatted sql
-- changeset HALODB:1764329711356 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_st_admin_route.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_st_admin_route.sql:null:37610a51db3824a2e48ae46579c0c2812a61c87c:create

create table halodb.mpd_st_admin_route (
    halo_code                varchar2(60 char) not null enable,
    admin_route_name         varchar2(1500 char),
    term_type_id             number,
    version_date             timestamp(6),
    owner_org_id             number,
    comment_admroute         varchar2(500 char),
    created_date             timestamp(6) default current_timestamp not null enable,
    created_by               varchar2(60 char),
    replaced_date            timestamp(6),
    nullified_date           timestamp(6),
    deprecated_flag          number,
    sender_local_code        varchar2(60 char),
    nullified_by             varchar2(60 char),
    mpd_st_admin_route_id    number default halo.seq_mpd_st_admin_route_pk.nextval not null enable,
    mpd_st_source_id         number,
    replaced_by              varchar2(60 char),
    parent_st_admin_route_id number,
    last_modified_date       timestamp(6) default current_timestamp,
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    api_modified_date        timestamp(6) generated always as ( greatest(created_date,
                                                                  nvl(nullified_date, created_date)) ) virtual,
    api_last_modified_date   timestamp(6) generated always as ( greatest(created_date,
                                                                       nvl(nullified_date, created_date),
                                                                       nvl(last_modified_date, created_date)) ) virtual
);

create unique index halodb.pk_mpd_st_admin_route on
    halodb.mpd_st_admin_route (
        mpd_st_admin_route_id
    );

alter table halodb.mpd_st_admin_route
    add constraint mpd_st_admin_route_created_date_nn check ( created_date is not null ) enable;

alter table halodb.mpd_st_admin_route
    add constraint pk_mpd_st_admin_route
        primary key ( mpd_st_admin_route_id )
            using index halodb.pk_mpd_st_admin_route enable;

