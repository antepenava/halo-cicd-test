-- liquibase formatted sql
-- changeset HALODB:1764329733622 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg_scope_lx_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg_scope_lx_delete_log.sql:null:ef2bccc6e4ed15f034104597890da3e90fd0bd15:create

create table halodb.whodd_sdg_scope_lx_delete_log (
    pk                    number default ( halo.seq_whodd_sdg_scope_lx_delete_log_pk.nextval ) not null enable,
    whodd_sdg_scope_lx_id number not null enable,
    deleted_rowid         varchar2(20 char),
    deleted_by            varchar2(60 char),
    session_id            varchar2(20 char),
    deleted_timestamp     timestamp(6),
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.whodd_sdg_scope_lx_delete_log
    add constraint whodd_sdg_scope_lx_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

