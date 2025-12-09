-- liquibase formatted sql
-- changeset HALODB:1764329724584 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_link_korea_cas_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_link_korea_cas_cd.sql:null:8d0a94392305d3fd9200b51fb0767eaf601351a4:create

create table halodb.whodd_c_link_korea_cas_cd (
    whodd_c_link_korea_cas_cd_id      number default halo.seq_whodd_c_link_korea_cas_cd_pk.nextval not null enable,
    whodd_c_link_korea_old_version_id number not null enable,
    whodd_c_link_korea_new_version_id number not null enable,
    cas_num                           varchar2(10 char) not null enable,
    cd_type                           varchar2(1 char) not null enable,
    last_modified_date                timestamp(6) not null enable,
    entity_id                         number default 1 not null enable
);

