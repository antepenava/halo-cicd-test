-- liquibase formatted sql
-- changeset HALODB:1764329662614 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_lv_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_lv_delete_log.sql:null:afbcc06be82b7acdc77f68c0611f9c45c84bd279:create

create table halodb.gom_lv_delete_log (
    deleted_rowid     varchar2(20 char),
    deleted_by        varchar2(60 char),
    session_id        varchar2(20 char),
    deleted_timestamp timestamp(6),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    lv_id             number not null
        enable novalidate,
    pk                number default ( halo.seq_gom_lv_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.gom_lv_delete_log
    add constraint gom_lv_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

