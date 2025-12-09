-- liquibase formatted sql
-- changeset HALODB:1764329720608 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_countries_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_countries_load.sql:null:10d674f1453223dfbb53f36bce7292b1287d6fa6:create

create table halodb.whodd_b_countries_load (
    country_code       varchar2(3 char),
    country_name       varchar2(30 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    language_code      varchar2(2 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
);

