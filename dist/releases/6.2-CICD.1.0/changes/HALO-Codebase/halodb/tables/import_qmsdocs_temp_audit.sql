-- liquibase formatted sql
-- changeset HALODB:1764329685606 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\import_qmsdocs_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/tables/import_qmsdocs_temp_audit.sql:null:b2bf4b913d9fc519567915548ecb77569ac86524:create

create table halodb.import_qmsdocs_temp_audit (
    audit_seq       number,
    old_new         varchar2(3 char),
    audit_user      varchar2(255 char),
    audit_timestamp timestamp(6),
    training_id     varchar2(50 char),
    name            varchar2(500 char),
    version         varchar2(10 char),
    process         varchar2(100 char),
    valid_from      varchar2(100 char),
    owner           varchar2(100 char),
    entity_id       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

alter table halodb.import_qmsdocs_temp_audit
    add constraint import_qmsdocs_temp_audit_pk primary key ( audit_seq,
                                                              old_new )
        using index enable;

