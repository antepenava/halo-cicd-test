-- liquibase formatted sql
-- changeset HALODB:1764329696517 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_contact_info_reporter_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_contact_info_reporter_delete_log.sql:null:9d903d95269e9abda64c897c9c3c52d07f5e26cd:create

create table halodb.mir_contact_info_reporter_delete_log (
    deleted_rowid                varchar2(20 char),
    deleted_by                   varchar2(60 char),
    session_id                   varchar2(20 char),
    deleted_timestamp            timestamp(6),
    entity_id                    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    mir_contact_info_reporter_id number not null enable,
    pk                           number default ( halo.seq_mir_contact_info_reporter_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.mir_contact_info_reporter_delete_log
    add constraint mir_contact_info_reporter_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

