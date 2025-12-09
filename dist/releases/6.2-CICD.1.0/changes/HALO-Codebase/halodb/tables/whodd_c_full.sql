-- liquibase formatted sql
-- changeset HALODB:1764329724063 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_full.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_full.sql:null:6f13caea68de1401aa9f6fd0e264a11550a519ab:create

create table halodb.whodd_c_full (
    drug_code                      varchar2(50 char),
    med_id                         varchar2(1500 char),
    drug_record_num                varchar2(50 char),
    seq_num1                       varchar2(5 char),
    seq_num2                       varchar2(5 char),
    seq_num3                       varchar2(20 char),
    seq_num4                       varchar2(20 char),
    generic                        varchar2(1 char),
    drug_name                      varchar2(1500 char),
    preferred_name                 varchar2(1500 char),
    pharm_form                     varchar2(2000 char),
    name_specifier                 varchar2(50 char),
    marketing_auth_num             varchar2(1500 char),
    marketing_auth_date            varchar2(1500 char),
    marketing_auth_withdrawal_date varchar2(1500 char),
    countries                      varchar2(1500 char),
    company                        varchar2(1500 char),
    mah                            varchar2(4000 char),
    reference_code                 varchar2(5 char),
    source_country                 varchar2(5 char),
    reference_year                 varchar2(5 char),
    product_type                   varchar2(5 char),
    product_group                  varchar2(5 char),
    create_date                    varchar2(8 char),
    date_changed                   varchar2(8 char),
    language_code                  varchar2(5 char),
    ingredient_names               varchar2(4000 char),
    atc_names                      varchar2(1500 char),
    strength_text                  varchar2(1500 char),
    last_modified_date             timestamp(6),
    entity_id                      number,
    count_ing                      number,
    ingredient_tokens              varchar2(1500 char),
    kr_mpid                        varchar2(1500 char),
    kr_substance_code              varchar2(1500 char),
    cas_number                     varchar2(1500 char),
    count_products                 number,
    country_tokens                 varchar2(500 char),
    admin_routes                   varchar2(2000 char),
    idf_codes                      varchar2(500 char),
    drug_code_l2                   varchar2(500 char) generated always as ( drug_record_num
                                                          || ' ' || seq_num1 ) virtual,
    drug_code_l3                   varchar2(500 char) generated always as ( drug_record_num
                                                          || ' '
                                                          || seq_num1
                                                          || ' ' || seq_num2 ) virtual,
    drug_code_l4                   varchar2(500 char) generated always as (
        case
            when nvl(seq_num3, '*') <> '*' then
                drug_record_num
                || ' '
                || seq_num1
                || ' '
                || seq_num2
                || ' '
                || seq_num3
        end
    ) virtual,
    drug_code_l5                   varchar2(500 char) generated always as (
        case
            when ( nvl(seq_num3, '*') <> '*'
                   and nvl(seq_num4, '*') <> '*' ) then
                drug_record_num
                || ' '
                || seq_num1
                || ' '
                || seq_num2
                || ' '
                || seq_num3
                || ' '
                || seq_num4
        end
    ) virtual,
    pharm_form_tokens              varchar2(500 char),
    strength                       varchar2(2000 char),
    ings                           varchar2(4000 char),
    ings_str                       varchar2(4000 char),
    ings_phf                       varchar2(4000 char),
    ings_str_phf                   varchar2(4000 char),
    str_only                       varchar2(4000 char),
    whodd_c_full_id                number default halo.seq_whodd_c_full_pk.nextval not null enable,
    parent_whodd_c_full_id         number,
    whodd_c_version_id             number not null enable,
    row_hash                       number(10, 0),
    drug_code_lowest               varchar2(104 char) generated always as (
        case
            when nvl(drug_record_num, '*') <> '*' then
                nvl(drug_record_num, '*')
                || ' '
                ||
                case
                    when ( nvl(seq_num1, '*') <> '*' ) then
                            ( nvl(seq_num1, '*')
                              || ' ' ||
                              case
                                  when ( nvl(seq_num2, '*') <> '*' ) then
                                        ( nvl(seq_num2, '*')
                                          || ' ' ||
                                          case
                                              when ( nvl(seq_num3, '*') <> '*' ) then
                                                    ( nvl(seq_num3, '*')
                                                      || ' ' ||
                                                      case
                                                          when ( nvl(seq_num4, '*') <> '*' ) then
                                                                nvl(seq_num4, '*')
                                                      end
                                                    )
                                          end
                                        )
                              end
                            )
                end
        end
    ) virtual,
    drug_code_search               varchar2(400 byte) generated always as ( replace(
        case
            when nvl(drug_record_num, '*') <> '*' then
                nvl(drug_record_num, '*')
                ||
                case
                    when(nvl(seq_num1, '*') <> '*') then
                            (nvl(seq_num1, '*') ||
                             case
                                 when(nvl(seq_num2, '*') <> '*') then
                                        (nvl(seq_num2, '*') ||
                                         case
                                             when(nvl(seq_num3, '*') <> '*') then
                                                    (nvl(seq_num3, '*') ||
                                                     case
                                                         when(nvl(seq_num4, '*') <> '*') then
                                                                nvl(seq_num4, '*')
                                                     end
                                                    )
                                         end
                                        )
                             end
                            )
                end
        end,
        '*',
        '') ) virtual
);

