-- liquibase formatted sql
-- changeset HALODB:1764329685852 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\import_trials_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/tables/import_trials_temp_audit.sql:null:96a6779c7dc1528f9cc5b0bb76daa242c82e411a:create

create table halodb.import_trials_temp_audit (
    trial_number    varchar2(50 char),
    product         varchar2(500 char),
    global_allergen varchar2(4000 char),
    objective       varchar2(4000 char),
    phase           varchar2(20 char),
    trial_type      varchar2(100 char),
    sponsor         varchar2(100 char),
    countries       varchar2(4000 char),
    status          varchar2(100 char),
    audit_seq       number,
    old_new         varchar2(3 char),
    audit_user      varchar2(255 char),
    audit_timestamp timestamp(6),
    ictr            varchar2(20 char),
    lplv            varchar2(20 char),
    entity_id       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

alter table halodb.import_trials_temp_audit
    add constraint import_trials_temp_audit_pk primary key ( audit_seq,
                                                             old_new )
        using index enable;

