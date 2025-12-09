-- liquibase formatted sql
-- changeset HALODB:1764329721230 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_ingredients.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_ingredients.sql:null:ef7874c5f7c03ac458cf7c2edaf3ceef4ce27a66:create

create table halodb.whodd_b_ingredients (
    drug_record_number     varchar2(6 char),
    seq_num1               varchar2(2 char),
    seq_num2               varchar2(3 char),
    check_digit            varchar2(1 char),
    cas_number             varchar2(10 char),
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    language_code          varchar2(2 char),
    last_modified_date     timestamp(6) default current_timestamp not null enable,
    whodd_b_ingredients_id number default halo.seq_whodd_b_ingredients_pk.nextval not null enable,
    whodd_b_version_id     number not null enable,
    row_hash               number(10, 0)
);

