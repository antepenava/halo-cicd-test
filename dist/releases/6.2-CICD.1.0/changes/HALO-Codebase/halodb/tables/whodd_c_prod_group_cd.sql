-- liquibase formatted sql
-- changeset HALODB:1764329727353 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_prod_group_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_prod_group_cd.sql:null:09d3bcd88c2d98fddf2a40a39847655791803cd8:create

create table halodb.whodd_c_prod_group_cd (
    whodd_c_prod_group_cd_id number default halo.seq_whodd_c_prod_group_cd_pk.nextval not null enable,
    whodd_c_old_version_id   number not null enable,
    whodd_c_new_version_id   number not null enable,
    prd_grp_id               varchar2(10 char) not null enable,
    cd_type                  varchar2(1 char) not null enable,
    last_modified_date       timestamp(6) not null enable,
    entity_id                number default 1 not null enable
);

