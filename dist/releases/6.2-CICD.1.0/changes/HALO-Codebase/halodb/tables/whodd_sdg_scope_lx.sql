-- liquibase formatted sql
-- changeset HALODB:1764329733485 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg_scope_lx.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg_scope_lx.sql:null:0832eb15417bd196b8daa2187de0f483c44a4ed4:create

create table halodb.whodd_sdg_scope_lx (
    scope_lx_id           varchar2(5 char),
    scope_name            varchar2(32 char),
    language_code         varchar2(5 char),
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    whodd_sdg_scope_lx_id number default halo.seq_whodd_sdg_scope_lx_pk.nextval not null enable,
    whodd_sdg_version_id  number not null enable,
    row_hash              number(10, 0)
);

