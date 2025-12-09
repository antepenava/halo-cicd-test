-- liquibase formatted sql
-- changeset HALODB:1764329729474 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_tree.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_tree.sql:null:93cd65d705c8161dbe6263657f6e0f73a655062a:create

create table halodb.whodd_c_tree (
    whodd_c_tree_id       number default halo.seq_whodd_c_tree_pk.nextval not null enable,
    parent_tree_id        varchar2(10 char) not null enable,
    tree_level            number,
    language_code         varchar2(5 char),
    drug_record_num       varchar2(6 char),
    seq_num1              varchar2(2 char),
    seq_num2              varchar2(3 char),
    seq_num3              varchar2(10 char),
    seq_num4              varchar2(10 char),
    strength_id           number generated always as ( to_number(substr(
        lpad(seq_num4, 10, '0'),
        5,
        6
    )) ) virtual,
    pharma_form_id        varchar2(10 char) generated always as ( substr(
        lpad(seq_num3, 10, '0'),
        8,
        3
    ) ) virtual,
    generic               varchar2(1 char),
    drug_name             varchar2(1500 char),
    name_specifier        varchar2(30 char),
    marketing_auth_num    varchar2(30 char),
    country               varchar2(10 char),
    company               varchar2(10 char),
    marketing_auth_holder varchar2(10 char),
    is_parent_node        number(1, 0),
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    drug_code             varchar2(100 char),
    whodd_c_version_id    number not null enable,
    row_hash              number(10, 0)
)
no inmemory;

