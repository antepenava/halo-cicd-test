-- liquibase formatted sql
-- changeset HALODB:1764329721889 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_link_korea_mpid_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_link_korea_mpid_cd.sql:null:9fa195d5f91c66c29ebea3093470d867f7498e62:create

create table halodb.whodd_b_link_korea_mpid_cd (
    whodd_b_link_korea_mpid_cd_id     number default halo.seq_whodd_b_link_korea_mpid_cd_pk.nextval not null enable,
    whodd_b_link_korea_old_version_id number not null enable,
    whodd_b_link_korea_new_version_id number not null enable,
    drug_record_number                varchar2(6 char) not null enable,
    seq_num1                          varchar2(2 char) not null enable,
    seq_num2                          varchar2(3 char) not null enable,
    cd_type                           varchar2(1 char) not null enable,
    last_modified_date                timestamp(6) not null enable,
    entity_id                         number default 1 not null enable
);

