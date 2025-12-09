-- liquibase formatted sql
-- changeset HALODB:1764329721453 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_ingredients_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_ingredients_load.sql:null:cd437e04a81a4a1318a0859831848e4da4c4ad42:create

create table halodb.whodd_b_ingredients_load (
    drug_record_number varchar2(6 char),
    seq_num1           varchar2(2 char),
    seq_num2           varchar2(3 char),
    check_digit        varchar2(1 char),
    cas_number         varchar2(10 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    language_code      varchar2(2 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
);

