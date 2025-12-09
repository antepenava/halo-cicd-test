-- liquibase formatted sql
-- changeset HALODB:1764329720400 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_countries.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_countries.sql:null:caccfba18b2e51bbaf9bcfa528c6b5d276bea53f:create

create table halodb.whodd_b_countries (
    country_code         varchar2(3 char),
    country_name         varchar2(30 char),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    language_code        varchar2(2 char),
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    whodd_b_countries_id number default halo.seq_whodd_b_countries_pk.nextval not null enable,
    whodd_b_version_id   number not null enable,
    row_hash             number(10, 0)
);

