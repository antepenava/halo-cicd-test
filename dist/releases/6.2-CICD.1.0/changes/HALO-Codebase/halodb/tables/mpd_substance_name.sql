-- liquibase formatted sql
-- changeset HALODB:1764329713551 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_substance_name.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_substance_name.sql:null:b2d4c1052c5bb2dbcdd0df8b3c808089a5775523:create

create table halodb.mpd_substance_name (
    mpd_substance_id       number not null disable,
    mpd_st_source_id       number,
    substance_name         varchar2(1500 char),
    language_code          varchar2(2 char),
    substance_name_type_id number,
    deprecated_flag        number,
    sender_local_code      varchar2(60 char),
    mpd_substance_name_id  number default halo.seq_mpd_substance_name_pk.nextval not null disable,
    last_modified_date     timestamp(6) default current_timestamp,
    simhash                number,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable
)
no inmemory
    parallel;

create unique index halodb.idx_mpd_substance_name_pk on
    halodb.mpd_substance_name (
        mpd_substance_name_id
    );

alter table halodb.mpd_substance_name
    add constraint mpd_substance_name_pk
        primary key ( mpd_substance_name_id )
            using index halodb.idx_mpd_substance_name_pk enable;

