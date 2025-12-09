-- liquibase formatted sql
-- changeset HALODB:1764329721291 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_ingredients_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_ingredients_cd.sql:null:464d608a212ef1b63b9293b40ac4b7d52de45b36:create

create table halodb.whodd_b_ingredients_cd (
    whodd_b_ingredients_cd_id number default halo.seq_whodd_b_ingredients_cd_pk.nextval not null enable,
    whodd_b_old_version_id    number not null enable,
    whodd_b_new_version_id    number not null enable,
    drug_record_number        varchar2(6 char) not null enable,
    seq_num1                  varchar2(2 char) not null enable,
    seq_num2                  varchar2(3 char) not null enable,
    cas_number                varchar2(10 char) not null enable,
    cd_type                   varchar2(1 char) not null enable,
    last_modified_date        timestamp(6) not null enable,
    entity_id                 number default 1 not null enable
);

