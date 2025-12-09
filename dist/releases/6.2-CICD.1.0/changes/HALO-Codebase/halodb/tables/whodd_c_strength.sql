-- liquibase formatted sql
-- changeset HALODB:1764329728356 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_strength.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_strength.sql:null:401d96439a3a879524391de585d421269905dd27:create

create table halodb.whodd_c_strength (
    strength_id         varchar2(10 char),
    strength_text       varchar2(500 char),
    language_code       varchar2(5 char),
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    whodd_c_strength_id number default halo.seq_whodd_c_strength_pk.nextval not null enable,
    whodd_c_version_id  number not null enable,
    row_hash            number(10, 0)
)
    parallel;

