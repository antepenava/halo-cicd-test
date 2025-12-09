-- liquibase formatted sql
-- changeset HALODB:1764329639242 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\adr_safety_report_rfi_field_delete_log.sql
-- sqlcl_snapshot src/database/halodb/tables/adr_safety_report_rfi_field_delete_log.sql:null:2ecf29bc7ccb431dfc1c1910fd74ddbecb670951:create

create table halodb.adr_safety_report_rfi_field_delete_log (
    deleted_rowid                  varchar2(20 char),
    deleted_by                     varchar2(60 char),
    session_id                     varchar2(20 char),
    deleted_timestamp              timestamp(6),
    entity_id                      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    adr_safety_report_rfi_field_id number not null enable,
    pk                             number default ( halo.seq_adr_safety_report_rfi_field_delete_log_pk.nextval ) not null enable
)
    parallel;

alter table halodb.adr_safety_report_rfi_field_delete_log
    add constraint adr_safety_report_rfi_field_delete_log_deleted_rowid_nn check ( deleted_rowid is not null ) enable;

