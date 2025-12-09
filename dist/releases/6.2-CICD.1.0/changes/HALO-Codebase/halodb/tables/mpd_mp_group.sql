-- liquibase formatted sql
-- changeset HALODB:1764329705970 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_mp_group.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_mp_group.sql:null:a1dd5d95f60f9dfbe4dc55031a3af318453e5231:create

create table halodb.mpd_mp_group (
    master_id              number not null disable,
    revision               number not null disable,
    mpd_st_source_id       number,
    name_variation_type_id number,
    sender_local_code      varchar2(60 char),
    product_type_id        number,
    comment_mp_group       varchar2(2000 char),
    mpd_pi_id              number,
    mpd_mp_group_id        number default halo.seq_mpd_mp_group_pk.nextval not null disable,
    halo_code              varchar2(43 byte) generated always as ( 'PGR' || trim(to_char(master_id)) ) virtual,
    last_modified_date     timestamp(6) default current_timestamp,
    suppress_coding_flag   number(1, 0),
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable
)
no inmemory
    parallel;

