-- liquibase formatted sql
-- changeset HALODB:1764329732613 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg_atc_preferred_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg_atc_preferred_cd.sql:null:d67ebd5444abfa33d6421fce2c65c8da58f31d2d:create

create table halodb.whodd_sdg_atc_preferred_cd (
    whodd_sdg_atc_preferred_cd_id number default halo.seq_whodd_sdg_atc_preferred_cd_pk.nextval not null enable,
    whodd_sdg_old_version_id      number not null enable,
    whodd_sdg_new_version_id      number not null enable,
    drug_record_num               varchar2(6 char) not null enable,
    seq_num1                      varchar2(2 char) not null enable,
    seq_num2                      varchar2(5 char) not null enable,
    atc_lx_id                     varchar2(7 char) not null enable,
    cd_type                       varchar2(1 char) not null enable,
    last_modified_date            timestamp(6) not null enable,
    entity_id                     number default 1 not null enable
);

