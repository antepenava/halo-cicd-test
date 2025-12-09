-- liquibase formatted sql
-- changeset HALODB:1764329711878 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_st_atc_load.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_st_atc_load.sql:null:0a2bdd9c17d4c201a9ec539f24107d6f503e76c9:create

create table halodb.mpd_st_atc_load (
    mpd_st_source_id   number,
    term_type_id       number,
    atc_code           varchar2(60 char) not null enable,
    atc_level          number,
    atc_code_desc      varchar2(200 char),
    version_date       varchar2(14 char),
    owner_org_id       number,
    comment_atccode    varchar2(500 char),
    created_date       timestamp(6) default current_timestamp not null enable,
    created_by         varchar2(60 char),
    deprecated_flag    number,
    sender_local_code  varchar2(60 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        1
    ) not null enable
)
no inmemory;

