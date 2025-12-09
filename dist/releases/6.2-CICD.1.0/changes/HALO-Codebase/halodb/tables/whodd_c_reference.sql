-- liquibase formatted sql
-- changeset HALODB:1764329727959 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_reference.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_reference.sql:null:34c0c8de5325661128e46642905803c04f45bb39:create

create table halodb.whodd_c_reference (
    reference_code       varchar2(10 char),
    reference            varchar2(80 char),
    country_code         varchar2(10 char),
    language_code        varchar2(5 char),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    whodd_c_reference_id number default halo.seq_whodd_c_reference_pk.nextval not null enable,
    whodd_c_version_id   number not null enable,
    row_hash             number(10, 0)
)
    parallel;

