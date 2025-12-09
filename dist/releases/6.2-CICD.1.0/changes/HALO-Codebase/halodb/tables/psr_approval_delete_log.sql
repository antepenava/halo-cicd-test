-- liquibase formatted sql
-- changeset HALODB:1764329714975 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\psr_approval_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/psr_approval_delete_log.sql:null:bfd119ce8743381562de9c7448b1df9085889347:create

create table halodb.psr_approval_delete_log (
    deleted_rowid     varchar2(20 char),
    deleted_by        varchar2(60 char),
    session_id        varchar2(20 char),
    deleted_timestamp timestamp(6),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    psr_approval_id   number not null enable,
    pk                number default ( halo.seq_psr_approval_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.psr_approval_delete_log
    add constraint psr_approval_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

