-- liquibase formatted sql
-- changeset HALODB:1764329721590 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_link_korea_cas_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_link_korea_cas_cd.sql:null:01efe6a623bab9040e7b3fdc041f65228333e7bd:create

create table halodb.whodd_b_link_korea_cas_cd (
    whodd_b_link_korea_cas_cd_id      number default halo.seq_whodd_b_link_korea_cas_cd_pk.nextval not null enable,
    whodd_b_link_korea_old_version_id number not null enable,
    whodd_b_link_korea_new_version_id number not null enable,
    cas_num                           varchar2(10 char) not null enable,
    cd_type                           varchar2(1 char) not null enable,
    last_modified_date                timestamp(6) not null enable,
    entity_id                         number default 1 not null enable
);

