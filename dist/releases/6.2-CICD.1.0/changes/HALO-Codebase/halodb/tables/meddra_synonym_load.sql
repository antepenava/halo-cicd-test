-- liquibase formatted sql
-- changeset HALODB:1764329694918 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_synonym_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_synonym_load.sql:null:43b3cb20f974f72ccb4e57226906af7055d88ca3:create

create table halodb.meddra_synonym_load (
    language_code      varchar2(5 char) not null enable,
    synonym_name       varchar2(4000 char) not null enable,
    standard_name      varchar2(4000 char),
    owner_org_id       number,
    mpd_st_source_id   number,
    sender_local_code  varchar2(1200 char),
    created_by         varchar2(1200 char),
    created_date       timestamp(6) default current_timestamp,
    updated_by         varchar2(1200 char),
    updated_date       timestamp(6),
    nullified_by       varchar2(1200 char),
    nullified_date     timestamp(6),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable
)
    parallel;

