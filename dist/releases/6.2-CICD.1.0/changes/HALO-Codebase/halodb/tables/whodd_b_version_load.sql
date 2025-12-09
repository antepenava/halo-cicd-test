-- liquibase formatted sql
-- changeset HALODB:1764329723161 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_version_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_version_load.sql:null:f5289dddcd490b81ef70e08163373562215612be:create

create table halodb.whodd_b_version_load (
    version            varchar2(60 char),
    short_version      varchar2(20 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable
)
    parallel;

