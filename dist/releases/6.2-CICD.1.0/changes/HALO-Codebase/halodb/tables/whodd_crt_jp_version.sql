-- liquibase formatted sql
-- changeset HALODB:1764329732202 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_version.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_version.sql:null:fc7929d0d2e655058710f5308b2c2b7f34cdd619:create

create table halodb.whodd_crt_jp_version (
    whodd_crt_jp_version_id number default halo.seq_whodd_crt_jp_version_pk.nextval not null enable,
    version                 varchar2(60 char),
    short_version           varchar2(20 char),
    language_code           varchar2(5 char),
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date      timestamp(6) default current_timestamp not null enable,
    version_date_number     number(8, 0)
)
    parallel;

