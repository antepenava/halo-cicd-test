-- liquibase formatted sql
-- changeset HALODB:1764329724222 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_ingredient_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_ingredient_cd.sql:null:905c627002f5e07da375ffcc80d5cb0f91c4fe2a:create

create table halodb.whodd_c_ingredient_cd (
    whodd_c_ingredient_cd_id number default halo.seq_whodd_c_ingredient_cd_pk.nextval not null enable,
    whodd_c_old_version_id   number not null enable,
    whodd_c_new_version_id   number not null enable,
    ingredient_id            varchar2(10 char) not null enable,
    cd_type                  varchar2(1 char) not null enable,
    last_modified_date       timestamp(6) not null enable,
    entity_id                number default 1 not null enable
);

