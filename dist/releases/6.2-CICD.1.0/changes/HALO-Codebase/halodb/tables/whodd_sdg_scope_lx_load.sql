-- liquibase formatted sql
-- changeset HALODB:1764329733703 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg_scope_lx_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg_scope_lx_load.sql:null:f2f089d782968a7b4c645617e73ebf9989446057:create

create table halodb.whodd_sdg_scope_lx_load (
    scope_lx_id        varchar2(5 char),
    scope_name         varchar2(32 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
);

