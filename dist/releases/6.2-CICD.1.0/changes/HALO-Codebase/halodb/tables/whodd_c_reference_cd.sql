-- liquibase formatted sql
-- changeset HALODB:1764329728035 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_reference_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_reference_cd.sql:null:f4fb1cfc0b8898d4af069b89b2e7b6679264b191:create

create table halodb.whodd_c_reference_cd (
    whodd_c_reference_cd_id number default halo.seq_whodd_c_reference_cd_pk.nextval not null enable,
    whodd_c_old_version_id  number not null enable,
    whodd_c_new_version_id  number not null enable,
    reference_code          varchar2(10 char) not null enable,
    cd_type                 varchar2(1 char) not null enable,
    last_modified_date      timestamp(6) not null enable,
    entity_id               number default 1 not null enable
);

