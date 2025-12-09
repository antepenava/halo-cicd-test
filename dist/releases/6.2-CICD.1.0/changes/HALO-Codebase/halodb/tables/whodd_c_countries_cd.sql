-- liquibase formatted sql
-- changeset HALODB:1764329723597 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_countries_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_countries_cd.sql:null:2f6752a3177701ba3a9cc96c4f3668e0c09a667e:create

create table halodb.whodd_c_countries_cd (
    whodd_c_countries_cd_id number default halo.seq_whodd_c_countries_cd_pk.nextval not null enable,
    whodd_c_old_version_id  number not null enable,
    whodd_c_new_version_id  number not null enable,
    country_code            varchar2(10 char) not null enable,
    cd_type                 varchar2(1 char) not null enable,
    last_modified_date      timestamp(6) not null enable,
    entity_id               number default 1 not null enable
);

