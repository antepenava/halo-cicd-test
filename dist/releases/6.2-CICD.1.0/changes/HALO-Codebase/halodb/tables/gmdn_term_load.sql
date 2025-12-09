-- liquibase formatted sql
-- changeset HALODB:1764329642350 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gmdn_term_load.sql
-- sqlcl_snapshot src/database/halodb/tables/gmdn_term_load.sql:null:e7f242e17f0f7241d0c9fcc9a1036fa70a517dce:create

create table halodb.gmdn_term_load (
    term_code       number,
    term_name       varchar2(200 char),
    term_definition varchar2(2000 char),
    term_status     varchar2(10 char),
    term_is_ivd     varchar2(10 char),
    created_date    varchar2(20 char),
    modified_date   varchar2(20 char),
    obsoleted_date  varchar2(20 char),
    entity_id       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

