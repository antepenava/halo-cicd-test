-- liquibase formatted sql
-- changeset HALODB:1764329723301 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_atc_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_atc_cd.sql:null:6133cf670ffbe7557eb14d530c8f7b7b76eee7db:create

create table halodb.whodd_c_atc_cd (
    whodd_c_atc_cd_id      number default halo.seq_whodd_c_atc_cd_pk.nextval not null enable,
    whodd_c_old_version_id number not null enable,
    whodd_c_new_version_id number not null enable,
    atc_code               varchar2(10 char) not null enable,
    cd_type                varchar2(1 char) not null enable,
    last_modified_date     timestamp(6) not null enable,
    entity_id              number default 1 not null enable
);

