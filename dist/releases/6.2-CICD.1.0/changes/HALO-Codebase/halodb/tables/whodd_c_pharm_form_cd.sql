-- liquibase formatted sql
-- changeset HALODB:1764329726632 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_pharm_form_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_pharm_form_cd.sql:null:38fb38770c7e1ee1661db7312ca2f0f0146a76ac:create

create table halodb.whodd_c_pharm_form_cd (
    whodd_c_pharm_form_cd_id number default halo.seq_whodd_c_pharm_form_cd_pk.nextval not null enable,
    whodd_c_old_version_id   number not null enable,
    whodd_c_new_version_id   number not null enable,
    pharma_form_id           varchar2(10 char) not null enable,
    cd_type                  varchar2(1 char) not null enable,
    last_modified_date       timestamp(6) not null enable,
    entity_id                number default 1 not null enable
);

