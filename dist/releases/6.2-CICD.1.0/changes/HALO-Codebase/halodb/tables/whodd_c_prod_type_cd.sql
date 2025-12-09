-- liquibase formatted sql
-- changeset HALODB:1764329727694 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_prod_type_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_prod_type_cd.sql:null:df1c5fd529a8d9e353c5dd671680ba98909ce0e1:create

create table halodb.whodd_c_prod_type_cd (
    whodd_c_prod_type_cd_id number default halo.seq_whodd_c_prod_type_cd_pk.nextval not null enable,
    whodd_c_old_version_id  number not null enable,
    whodd_c_new_version_id  number not null enable,
    prd_type_id             varchar2(10 char) not null enable,
    cd_type                 varchar2(1 char) not null enable,
    last_modified_date      timestamp(6) not null enable,
    entity_id               number default 1 not null enable
);

