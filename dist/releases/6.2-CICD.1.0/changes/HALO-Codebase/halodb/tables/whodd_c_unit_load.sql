-- liquibase formatted sql
-- changeset HALODB:1764329730243 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_unit_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_unit_load.sql:null:14f9c2ff49002d5ff02b1dc7a7661fcfd4379851:create

create table halodb.whodd_c_unit_load (
    unit_id            varchar2(10 char),
    unit_text          varchar2(40 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
)
    parallel;

