-- liquibase formatted sql
-- changeset HALODB:1764329700681 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_mfr_investigation_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_mfr_investigation_delete_log.sql:null:bf7cdb3e83455857abff66dca5dd3f4f4af36307:create

create table halodb.mir_mfr_investigation_delete_log (
    deleted_rowid            varchar2(20 char),
    deleted_by               varchar2(60 char),
    session_id               varchar2(20 char),
    deleted_timestamp        timestamp(6),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    mir_mfr_investigation_id number not null enable,
    pk                       number default ( halo.seq_mir_mfr_investigation_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.mir_mfr_investigation_delete_log
    add constraint mir_mfr_investigation_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

