-- liquibase formatted sql
-- changeset HALODB:1764329661257 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_event_listedness_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_event_listedness_delete_log.sql:null:abb2b6b68eddcb07781f9873bd3bb81be1ea65b5:create

create table halodb.gom_event_listedness_delete_log (
    deleted_rowid           varchar2(20 char),
    deleted_by              varchar2(60 char),
    session_id              varchar2(20 char),
    deleted_timestamp       timestamp(6),
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_event_listedness_id number not null enable,
    pk                      number default ( halo.seq_gom_event_listedness_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.gom_event_listedness_delete_log
    add constraint gom_event_listedness_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

