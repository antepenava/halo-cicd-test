-- liquibase formatted sql
-- changeset HALODB:1764329638731 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\adr_safety_report_field_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/adr_safety_report_field_delete_log.sql:null:b3e08ef0e6f5da563849a7836c4d421ce7985ebe:create

create table halodb.adr_safety_report_field_delete_log (
    deleted_rowid              varchar2(20 char),
    deleted_by                 varchar2(60 char),
    session_id                 varchar2(20 char),
    deleted_timestamp          timestamp(6),
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    adr_safety_report_field_id number not null enable,
    pk                         number default ( halo.seq_adr_safety_report_field_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.adr_safety_report_field_delete_log
    add constraint adr_safety_report_field_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

