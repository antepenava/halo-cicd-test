-- liquibase formatted sql
-- changeset HALODB:1764329726799 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_pharm_form_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_pharm_form_load.sql:null:c6a3f1b6a854cd79a818b1434ec0c36b2520f3af:create

create table halodb.whodd_c_pharm_form_load (
    pharma_form_id     varchar2(10 char),
    form_text          varchar2(80 char),
    language_code      varchar2(5 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
)
    parallel;

