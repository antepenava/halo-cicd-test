-- liquibase formatted sql
-- changeset HALODB:1764329727626 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_prod_type.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_prod_type.sql:null:6bf899c04bfa1ad1c21a3fcd330781cccb7bb090:create

create table halodb.whodd_c_prod_type (
    prd_type_id          varchar2(10 char),
    prd_text             varchar2(80 char),
    language_code        varchar2(5 char),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    whodd_c_prod_type_id number default halo.seq_whodd_c_prod_type_pk.nextval not null enable,
    whodd_c_version_id   number not null enable,
    row_hash             number(10, 0)
)
    parallel;

