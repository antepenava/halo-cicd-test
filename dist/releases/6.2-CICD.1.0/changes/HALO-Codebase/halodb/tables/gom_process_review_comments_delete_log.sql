-- liquibase formatted sql
-- changeset HALODB:1764329669376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_process_review_comments_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_process_review_comments_delete_log.sql:null:e4cba3406593678b11b91c715fc516e384116b6c:create

create table halodb.gom_process_review_comments_delete_log (
    deleted_rowid                  varchar2(20 char),
    deleted_by                     varchar2(60 char),
    session_id                     varchar2(20 char),
    deleted_timestamp              timestamp(6),
    entity_id                      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_process_review_comments_id number not null enable,
    pk                             number default ( halo.seq_gom_process_review_comments_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.gom_process_review_comments_delete_log
    add constraint gom_process_review_comments_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

