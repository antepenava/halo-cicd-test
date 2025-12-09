-- liquibase formatted sql
-- changeset HALODB:1764329692078 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_low_level_term_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_low_level_term_delete_log.sql:null:8dea7c692a62ce438b2ac15c8b6d281a60980c0c:create

create table halodb.meddra_seq_low_level_term_delete_log (
    pk                           number default ( halo.seq_meddra_seq_low_level_term_delete_log_pk.nextval ) not null enable,
    meddra_seq_low_level_term_id number not null enable,
    deleted_rowid                varchar2(20 char),
    deleted_by                   varchar2(60 char),
    session_id                   varchar2(20 char),
    deleted_timestamp            timestamp(6),
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

alter table halodb.meddra_seq_low_level_term_delete_log
    add constraint meddra_seq_low_level_term_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

