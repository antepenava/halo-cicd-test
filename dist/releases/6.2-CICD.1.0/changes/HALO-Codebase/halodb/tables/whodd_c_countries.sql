-- liquibase formatted sql
-- changeset HALODB:1764329723536 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_countries.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_countries.sql:null:fc01ee3fdc8a2be9fa44962542884b4b1e8f03b7:create

create table halodb.whodd_c_countries (
    country_code         varchar2(10 char),
    country_name         varchar2(80 char),
    language_code        varchar2(5 char),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    whodd_c_countries_id number default halo.seq_whodd_c_countries_pk.nextval not null enable,
    whodd_c_version_id   number not null enable,
    row_hash             number(10, 0)
)
    parallel;

