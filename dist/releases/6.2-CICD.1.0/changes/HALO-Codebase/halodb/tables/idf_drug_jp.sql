-- liquibase formatted sql
-- changeset HALODB:1764329683384 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idf_drug_jp.sql
-- sqlcl_snapshot src/database/halodb/tables/idf_drug_jp.sql:null:80a5e09e9a50c8d4810745b240ff8c94a2bc3816:create

create table halodb.idf_drug_jp (
    release_version        number not null disable,
    release_file_type      varchar2(1 char) not null disable,
    maintenance_seq        number not null disable,
    maintenance_flag       varchar2(1 char),
    drug_code              varchar2(50 char) not null disable,
    drug_classification    number(1, 0),
    usage_classification_1 number(1, 0),
    usage_classification_2 varchar2(1 char),
    standard_name_code     number,
    drug_name_kanji        varchar2(500 char) not null disable,
    drug_name_kana         varchar2(500 char),
    generic_name_kanji     varchar2(500 char),
    generic_name_kana      varchar2(500 char),
    manufacturer_code      number,
    manufacturer_abbrev    varchar2(50 char),
    drug_code_category_1   varchar2(1 char) not null disable,
    drug_code_category_2   number not null disable,
    loaded_timestamp       timestamp(6),
    processed_timestamp    timestamp(6),
    last_modified_date     timestamp(6) default current_timestamp not null disable,
    entity_id              number default 0 not null disable,
    dosage_form_code       varchar2(50 char),
    dosage_form_code_01    varchar2(2 char) generated always as ( substr(dosage_form_code, 1, 2) ) virtual,
    dosage_form_code_02    varchar2(2 char) generated always as ( substr(dosage_form_code, 3, 2) ) virtual,
    dosage_form_code_03    varchar2(2 char) generated always as ( substr(dosage_form_code, 5, 2) ) virtual,
    dosage_form_code_04    varchar2(2 char) generated always as ( substr(dosage_form_code, 7, 2) ) virtual,
    dosage_form_code_05    varchar2(2 char) generated always as ( substr(dosage_form_code, 9, 2) ) virtual,
    dosage_form_code_06    varchar2(2 char) generated always as ( substr(dosage_form_code, 11, 2) ) virtual,
    dosage_form_code_07    varchar2(2 char) generated always as ( substr(dosage_form_code, 13, 2) ) virtual,
    dosage_form_code_08    varchar2(2 char) generated always as ( substr(dosage_form_code, 15, 2) ) virtual,
    dosage_form_code_09    varchar2(2 char) generated always as ( substr(dosage_form_code, 17, 2) ) virtual,
    dosage_form_code_10    varchar2(2 char) generated always as ( substr(dosage_form_code, 19, 2) ) virtual,
    idf_drug_jp_id         number default ( halo.seq_idf_drug_jp_pk.nextval ) not null disable,
    maintenance_time       varchar2(4 char)
)
no inmemory;

