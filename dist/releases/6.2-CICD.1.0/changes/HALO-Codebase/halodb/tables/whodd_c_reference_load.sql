-- liquibase formatted sql
-- changeset HALODB:1764329728258 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_reference_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_reference_load.sql:null:366e8a983134c3bb81776642ee94da52b84f083b:create

create table halodb.whodd_c_reference_load (
    reference_code     varchar2(10 char),
    reference          varchar2(80 char),
    country_code       varchar2(10 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
)
    parallel;

