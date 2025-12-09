-- liquibase formatted sql
-- changeset HALODB:1764329733770 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg_version.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg_version.sql:null:e7f8bcb180efb154017bbb073a15fdf6666aaa46:create

create table halodb.whodd_sdg_version (
    whodd_sdg_version_id number default halo.seq_whodd_sdg_version_pk.nextval not null enable,
    version              varchar2(60 char),
    short_version        varchar2(20 char),
    language_code        varchar2(5 char),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    version_date_number  number(8, 0)
)
    parallel;

