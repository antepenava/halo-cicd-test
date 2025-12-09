-- liquibase formatted sql
-- changeset HALODB:1764329720751 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_drug_dict_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_drug_dict_cd.sql:null:28a6287c1fdf55a98c7b93148258cc29d32bb9d9:create

create table halodb.whodd_b_drug_dict_cd (
    whodd_b_drug_dict_cd_id number default halo.seq_whodd_b_drug_dict_cd_pk.nextval not null enable,
    whodd_b_old_version_id  number not null enable,
    whodd_b_new_version_id  number not null enable,
    drug_record_number      varchar2(6 char) not null enable,
    seq_num1                varchar2(2 char) not null enable,
    seq_num2                varchar2(3 char) not null enable,
    cd_type                 varchar2(1 char) not null enable,
    last_modified_date      timestamp(6) not null enable,
    entity_id               number default 1 not null enable
);

