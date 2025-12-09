-- liquibase formatted sql
-- changeset HALODB:1764329706646 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_mp_name.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_mp_name.sql:null:1e7253c1bcb8d765e39bbc3cb1ee853780423259:create

create table halodb.mpd_mp_name (
    mpd_mp_name_id     number default halo.seq_mpd_mp_name_pk.nextval not null disable,
    mpd_mp_id          number,
    mpd_st_source_id   number,
    name_variation     varchar2(1500 char),
    language_code      varchar2(5 char),
    sender_local_code  varchar2(60 char),
    last_modified_date timestamp(6) default current_timestamp,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable
)
no inmemory
    parallel;

create unique index halodb.idx_mpd_mp_name_pk on
    halodb.mpd_mp_name (
        mpd_mp_name_id
    );

alter table halodb.mpd_mp_name
    add constraint mpd_mp_name_pk
        primary key ( mpd_mp_name_id )
                using index halodb.idx_mpd_mp_name_pk enable
            novalidate;

