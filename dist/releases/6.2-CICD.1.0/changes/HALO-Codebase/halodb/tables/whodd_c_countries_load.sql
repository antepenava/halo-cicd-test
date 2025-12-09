-- liquibase formatted sql
-- changeset HALODB:1764329723779 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_countries_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_countries_load.sql:null:ac7fd7c573eb9ee2ca1ea405d5784c6365d53a4b:create

create table halodb.whodd_c_countries_load (
    country_code       varchar2(10 char),
    country_name       varchar2(80 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
)
    parallel;

