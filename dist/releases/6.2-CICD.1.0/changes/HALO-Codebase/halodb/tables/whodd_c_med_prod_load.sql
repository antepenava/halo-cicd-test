-- liquibase formatted sql
-- changeset HALODB:1764329725884 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_med_prod_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_med_prod_load.sql:null:c1cd91b5a52cf6c58469f79121435ba8beb77ef9:create

create table halodb.whodd_c_med_prod_load (
    med_prod_id                    varchar2(10 char),
    med_id                         varchar2(35 char),
    drug_record_num                varchar2(6 char),
    seq_num1                       varchar2(2 char),
    seq_num2                       varchar2(3 char),
    seq_num3                       varchar2(10 char),
    seq_num4                       varchar2(10 char),
    generic                        varchar2(1 char),
    drug_name                      varchar2(1500 char),
    name_specifier                 varchar2(30 char),
    marketing_auth_num             varchar2(30 char),
    marketing_auth_date            varchar2(8 char),
    marketing_auth_withdrawal_date varchar2(8 char),
    country                        varchar2(10 char),
    company                        varchar2(10 char),
    marketing_auth_holder          varchar2(10 char),
    reference_code                 varchar2(10 char),
    source_country                 varchar2(10 char),
    reference_year                 varchar2(3 char),
    product_type                   varchar2(10 char),
    product_group                  varchar2(10 char),
    create_date                    varchar2(8 char),
    date_changed                   varchar2(8 char),
    language_code                  varchar2(5 char),
    entity_id                      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date             timestamp(6) default current_timestamp not null enable,
    short_version                  varchar2(20 char)
)
    parallel;

