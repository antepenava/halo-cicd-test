-- liquibase formatted sql
-- changeset HALODB:1764329644201 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_audit_chars.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_audit_chars.sql:null:d8225063a0555c73ee248580e5a54f9b16472aaa:create

create table halodb.gom_audit_chars (
    gom_audit_chars_id number default halo.seq_gom_audit_chars_pk.nextval not null enable,
    field_label        varchar2(4000 char),
    field_value        varchar2(4000 char),
    update_user        varchar2(100 char),
    record_version     number,
    process_record_id  number,
    update_time        timestamp(6),
    audit_value_old    varchar2(4000 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

