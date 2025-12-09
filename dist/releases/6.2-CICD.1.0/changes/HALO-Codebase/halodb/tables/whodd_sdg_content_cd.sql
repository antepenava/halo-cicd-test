-- liquibase formatted sql
-- changeset HALODB:1764329733023 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg_content_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg_content_cd.sql:null:af4261a0b8969284fdaa3d34e7480fb0c9cde914:create

create table halodb.whodd_sdg_content_cd (
    whodd_sdg_content_cd_id  number default halo.seq_whodd_sdg_content_cd_pk.nextval not null enable,
    whodd_sdg_old_version_id number not null enable,
    whodd_sdg_new_version_id number not null enable,
    group_id                 number not null enable,
    drug_record_num          varchar2(6 char) not null enable,
    seq_num1                 varchar2(2 char) not null enable,
    seq_num2                 varchar2(5 char) not null enable,
    cd_type                  varchar2(1 char) not null enable,
    last_modified_date       timestamp(6) not null enable,
    entity_id                number default 1 not null enable
);

