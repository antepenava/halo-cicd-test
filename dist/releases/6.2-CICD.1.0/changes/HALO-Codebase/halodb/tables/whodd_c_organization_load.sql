-- liquibase formatted sql
-- changeset HALODB:1764329726479 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_organization_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_organization_load.sql:null:c44ad64dc84696b30b89585527176986118a8f35:create

create table halodb.whodd_c_organization_load (
    organization_id    varchar2(10 char),
    name               varchar2(81 char),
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

