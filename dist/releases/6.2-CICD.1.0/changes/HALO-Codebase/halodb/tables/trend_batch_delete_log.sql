-- liquibase formatted sql
-- changeset HALODB:1764329719676 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\trend_batch_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/trend_batch_delete_log.sql:null:f4c9f4cfd7ec66e0ea905fcb4beb4938c661f355:create

create table halodb.trend_batch_delete_log (
    deleted_rowid     varchar2(20 char),
    deleted_by        varchar2(60 char),
    session_id        varchar2(20 char),
    deleted_timestamp timestamp(6),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    trend_batch_id    number not null enable,
    pk                number default ( halo.seq_trend_batch_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.trend_batch_delete_log
    add constraint trend_batch_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

