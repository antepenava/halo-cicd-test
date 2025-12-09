-- liquibase formatted sql
-- changeset HALODB:1764329722341 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_manufacturers.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_manufacturers.sql:null:1e271a5b6844aedd71f41668c27931debc4e93c4:create

create table halodb.whodd_b_manufacturers (
    company_code             varchar2(5 char),
    name                     varchar2(70 char),
    country_code             varchar2(3 char),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    language_code            varchar2(2 char),
    last_modified_date       timestamp(6) default current_timestamp not null enable,
    whodd_b_manufacturers_id number default halo.seq_whodd_b_manufacturers_pk.nextval not null enable,
    whodd_b_version_id       number not null enable,
    row_hash                 number(10, 0)
);

