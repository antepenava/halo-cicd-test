-- liquibase formatted sql
-- changeset HALODB:1764329730990 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_atc_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_atc_cd.sql:null:522e9a27d05bbb4a58a06a307755adbf0a5df7d1:create

create table halodb.whodd_crt_jp_atc_cd (
    whodd_crt_jp_atc_cd_id      number default halo.seq_whodd_crt_jp_atc_cd_pk.nextval not null enable,
    whodd_crt_jp_old_version_id number not null enable,
    whodd_crt_jp_new_version_id number not null enable,
    drug_code                   varchar2(11 char) not null enable,
    atc_code                    varchar2(7 char) not null enable,
    cd_type                     varchar2(1 char) not null enable,
    last_modified_date          timestamp(6) not null enable,
    entity_id                   number default 1 not null enable
);

