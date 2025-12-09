-- liquibase formatted sql
-- changeset HALODB:1764329724930 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_link_korea_mpid_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_link_korea_mpid_cd.sql:null:f977c3f1695c01965b956b8d528e335906978525:create

create table halodb.whodd_c_link_korea_mpid_cd (
    whodd_c_link_korea_mpid_cd_id     number default halo.seq_whodd_c_link_korea_mpid_cd_pk.nextval not null enable,
    whodd_c_link_korea_old_version_id number not null enable,
    whodd_c_link_korea_new_version_id number not null enable,
    med_prod_id                       varchar2(10 char) not null enable,
    kr_std_prod_code                  varchar2(9 char) not null enable,
    cd_type                           varchar2(1 char) not null enable,
    last_modified_date                timestamp(6) not null enable,
    entity_id                         number default 1 not null enable
);

