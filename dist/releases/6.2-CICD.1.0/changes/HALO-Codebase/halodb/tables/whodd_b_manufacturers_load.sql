-- liquibase formatted sql
-- changeset HALODB:1764329722544 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_manufacturers_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_manufacturers_load.sql:null:773d7f8f0622e657c0b69222727401de86f488aa:create

create table halodb.whodd_b_manufacturers_load (
    company_code       varchar2(5 char),
    name               varchar2(70 char),
    country_code       varchar2(3 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    language_code      varchar2(2 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
);

