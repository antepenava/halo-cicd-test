-- liquibase formatted sql
-- changeset HALODB:1764329730655 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_version.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_version.sql:null:1580f9542b31bf3fd41410561a21f773d2fb5565:create

create table halodb.whodd_c_version (
    whodd_c_version_id  number default halo.seq_whodd_c_version_pk.nextval not null enable,
    version             varchar2(60 char),
    short_version       varchar2(20 char),
    language_code       varchar2(5 char),
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    version_date_number number(8, 0)
)
    parallel;

