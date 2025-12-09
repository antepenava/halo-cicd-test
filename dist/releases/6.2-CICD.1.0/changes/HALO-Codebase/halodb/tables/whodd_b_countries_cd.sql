-- liquibase formatted sql
-- changeset HALODB:1764329720461 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_countries_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_countries_cd.sql:null:e572866ba923673ff079794aa63f0f664a8001cb:create

create table halodb.whodd_b_countries_cd (
    whodd_b_countries_cd_id number default halo.seq_whodd_b_countries_cd_pk.nextval not null enable,
    whodd_b_old_version_id  number not null enable,
    whodd_b_new_version_id  number not null enable,
    country_code            varchar2(3 char) not null enable,
    cd_type                 varchar2(1 char) not null enable,
    last_modified_date      timestamp(6) not null enable,
    entity_id               number default 1 not null enable
);

