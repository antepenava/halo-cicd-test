-- liquibase formatted sql
-- changeset HALODB:1764329725587 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_med_prod.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_med_prod.sql:null:561edf729b2793a1927cd3980f499c7bd3033a32:create

create table halodb.whodd_c_med_prod (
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
    drug_code_l2                   varchar2(9 char) generated always as ( drug_record_num
                                                        || ' ' || seq_num1 ) virtual,
    drug_code_l3                   varchar2(13 char) generated always as ( drug_record_num
                                                         || ' '
                                                         || seq_num1
                                                         || ' ' || seq_num2 ) virtual,
    drug_code_l4                   varchar2(24 char) generated always as ( drug_record_num
                                                         || ' '
                                                         || seq_num1
                                                         || ' '
                                                         || seq_num2
                                                         || ' ' || seq_num3 ) virtual,
    drug_code_l5                   varchar2(35 char) generated always as ( drug_record_num
                                                         || ' '
                                                         || seq_num1
                                                         || ' '
                                                         || seq_num2
                                                         || ' '
                                                         || seq_num3
                                                         || ' ' || seq_num4 ) virtual,
    strength_id                    number generated always as ( to_number(substr(
        lpad(seq_num4, 10, '0'),
        5,
        6
    )) ) virtual,
    pharma_form_id                 varchar2(10 char) generated always as ( substr(
        lpad(seq_num3, 10, '0'),
        8,
        3
    ) ) virtual,
    ings                           varchar2(4000 char),
    ings_str                       varchar2(4000 char),
    ings_phf                       varchar2(4000 char),
    ings_str_phf                   varchar2(4000 char),
    num_of_pp                      number,
    str_only                       varchar2(4000 char),
    drug_code_search               varchar2(128 byte) generated always as ( replace(
        case
            when(nvl(seq_num3, '*') <> '*'
                 and nvl(seq_num4, '*') <> '*') then
                drug_record_num
                || ' '
                || seq_num1
                || ' '
                || seq_num2
                || ' '
                || seq_num3
                || ' '
                || seq_num4
        end,
        ' ',
        '') ) virtual,
    whodd_c_med_prod_id            number default halo.seq_whodd_c_med_prod_pk.nextval not null enable,
    parent_med_prod_id             varchar2(10 char),
    top_atc_codes                  varchar2(2000 char),
    top_atc_texts                  varchar2(4000 char),
    whodd_c_version_id             number not null enable,
    med_prod_id_num                number,
    row_hash                       number
)
    cache
        parallel;

