-- liquibase formatted sql
-- changeset HALODB:1764329720907 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_drug_dict_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_drug_dict_load.sql:null:590c3c22c18668cae99335939de6c443363b5837:create

create table halodb.whodd_b_drug_dict_load (
    drug_record_number varchar2(6 char),
    seq_num1           varchar2(2 char),
    seq_num2           varchar2(3 char),
    check_digit        varchar2(1 char),
    designation        varchar2(1 char),
    reference_year     varchar2(4 char),
    reference_code     varchar2(4 char),
    company_code       varchar2(5 char),
    numb_ingredients   varchar2(2 char),
    salt_code          varchar2(1 char),
    year_quarter       varchar2(3 char),
    drug_name          varchar2(1500 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    language_code      varchar2(2 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
);

