-- liquibase formatted sql
-- changeset HALODB:1764329715288 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\psr_batch_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/psr_batch_delete_log.sql:null:f1690b360187b7f14bd5438e4efdb3f0dce65d73:create

create table halodb.psr_batch_delete_log (
    deleted_rowid     varchar2(20 char),
    deleted_by        varchar2(60 char),
    session_id        varchar2(20 char),
    deleted_timestamp timestamp(6),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    psr_batch_id      number not null enable,
    pk                number default ( halo.seq_psr_batch_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.psr_batch_delete_log
    add constraint psr_batch_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

