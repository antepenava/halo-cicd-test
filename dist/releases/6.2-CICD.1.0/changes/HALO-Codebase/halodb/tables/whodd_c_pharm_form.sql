-- liquibase formatted sql
-- changeset HALODB:1764329726556 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_pharm_form.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_pharm_form.sql:null:a7bb861528e7f081f8fa081e08336f89f07a6855:create

create table halodb.whodd_c_pharm_form (
    pharma_form_id        varchar2(10 char),
    form_text             varchar2(80 char),
    language_code         varchar2(5 char),
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    whodd_c_pharm_form_id number default halo.seq_whodd_c_pharm_form_pk.nextval not null enable,
    whodd_c_version_id    number not null enable,
    row_hash              number(10, 0)
)
    parallel;

