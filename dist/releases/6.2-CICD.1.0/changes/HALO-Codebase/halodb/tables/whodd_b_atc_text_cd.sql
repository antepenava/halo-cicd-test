-- liquibase formatted sql
-- changeset HALODB:1764329720160 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_atc_text_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_atc_text_cd.sql:null:b728bf85862daadd53d91c5319691beaf7c2fa4e:create

create table halodb.whodd_b_atc_text_cd (
    whodd_b_atc_text_cd_id number default halo.seq_whodd_b_atc_text_cd_pk.nextval not null enable,
    whodd_b_old_version_id number not null enable,
    whodd_b_new_version_id number not null enable,
    atc_code               varchar2(7 char) not null enable,
    cd_type                varchar2(1 char) not null enable,
    last_modified_date     timestamp(6) not null enable,
    entity_id              number default 1 not null enable
);

