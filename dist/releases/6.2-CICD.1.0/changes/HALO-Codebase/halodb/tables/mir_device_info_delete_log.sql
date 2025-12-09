-- liquibase formatted sql
-- changeset HALODB:1764329698537 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mir_device_info_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/mir_device_info_delete_log.sql:null:a74fa1da8b1c86e899a52299af86c5b9beb3c764:create

create table halodb.mir_device_info_delete_log (
    deleted_rowid      varchar2(20 char),
    deleted_by         varchar2(60 char),
    session_id         varchar2(20 char),
    deleted_timestamp  timestamp(6),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    mir_device_info_id number not null enable,
    pk                 number default ( halo.seq_mir_device_info_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.mir_device_info_delete_log
    add constraint mir_device_info_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

