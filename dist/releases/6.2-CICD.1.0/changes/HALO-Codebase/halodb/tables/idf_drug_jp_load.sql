-- liquibase formatted sql
-- changeset HALODB:1764329683573 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\idf_drug_jp_load.sql
-- sqlcl_snapshot src/database/halodb/tables/idf_drug_jp_load.sql:null:2663dff82aca76358c5948a63960c52fac2bac41:create

create table halodb.idf_drug_jp_load (
    release_version        number not null disable,
    release_file_type      varchar2(1 char) not null disable,
    maintenance_seq        number not null disable,
    maintenance_flag       varchar2(1 char),
    drug_code              varchar2(50 char) not null disable,
    drug_classification    number(1, 0),
    usage_classification_1 number(1, 0),
    usage_classification_2 varchar2(1 char),
    standard_name_code     number,
    drug_name_kanji        varchar2(2000 char) not null disable,
    drug_name_kana         varchar2(2000 char),
    generic_name_kanji     varchar2(2000 char),
    generic_name_kana      varchar2(2000 char),
    manufacturer_code      number,
    manufacturer_abbrev    varchar2(50 char),
    drug_code_category_1   varchar2(1 char) not null disable,
    drug_code_category_2   number not null disable,
    loaded_timestamp       timestamp(6),
    last_modified_date     timestamp(6) default current_timestamp not null disable,
    entity_id              number default 0 not null disable,
    dosage_form_code       varchar2(50 char),
    maintenance_time       varchar2(4 char)
)
no inmemory;

