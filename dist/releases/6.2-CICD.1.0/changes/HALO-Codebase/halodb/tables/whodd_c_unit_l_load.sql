-- liquibase formatted sql
-- changeset HALODB:1764329730165 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_unit_l_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_unit_l_load.sql:null:408e5391f743c6af3ce790028982515ecac3af3c:create

create table halodb.whodd_c_unit_l_load (
    unit_id            varchar2(10 char),
    unit_text          varchar2(100 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
)
    parallel;

