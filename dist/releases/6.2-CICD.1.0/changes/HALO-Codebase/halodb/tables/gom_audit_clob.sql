-- liquibase formatted sql
-- changeset HALODB:1764329644257 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_audit_clob.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_audit_clob.sql:null:239a569c014cc7d27e05d10a3e9a42345470c42e:create

create table halodb.gom_audit_clob (
    gom_audit_clob_id number default halo.gom_audit_clob_seq.nextval not null enable,
    field_label       varchar2(500 char),
    field_value       clob,
    update_user       varchar2(100 char),
    record_version    number,
    process_record_id number,
    update_time       timestamp(6),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

