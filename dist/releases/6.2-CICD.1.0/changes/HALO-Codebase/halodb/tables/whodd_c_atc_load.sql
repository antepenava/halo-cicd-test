-- liquibase formatted sql
-- changeset HALODB:1764329723464 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_atc_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_atc_load.sql:null:59687fe7b64c9f5a65bc67ba8765e636833db9fa:create

create table halodb.whodd_c_atc_load (
    atc_code           varchar2(10 char),
    atc_level          varchar2(1 char),
    atc_text           varchar2(110 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
)
    parallel;

