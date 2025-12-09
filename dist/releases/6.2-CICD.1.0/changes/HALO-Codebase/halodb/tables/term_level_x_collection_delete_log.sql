-- liquibase formatted sql
-- changeset HALODB:1764329718949 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\term_level_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/term_level_x_collection_delete_log.sql:null:fe95825fa8b4cd589a7e80da10bb368199383187:create

create table halodb.term_level_x_collection_delete_log (
    deleted_rowid              varchar2(20 char),
    deleted_by                 varchar2(60 char),
    session_id                 varchar2(20 char),
    deleted_timestamp          timestamp(6),
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    term_level_x_collection_id number not null enable,
    pk                         number default ( halo.seq_term_level_x_collection_delete_log_pk.nextval ) not null enable
);

alter table halodb.term_level_x_collection_delete_log
    add constraint term_level_x_collection_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

