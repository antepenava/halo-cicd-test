-- liquibase formatted sql
-- changeset HALODB:1764329728818 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_substance_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_substance_cd.sql:null:6bbc479eeb19e25fba9135c3678cf2e8565db8bd:create

create table halodb.whodd_c_substance_cd (
    whodd_c_substance_cd_id number default halo.seq_whodd_c_substance_cd_pk.nextval not null enable,
    whodd_c_old_version_id  number not null enable,
    whodd_c_new_version_id  number not null enable,
    substance_id            varchar2(10 char) not null enable,
    cd_type                 varchar2(1 char) not null enable,
    last_modified_date      timestamp(6) not null enable,
    entity_id               number default 1 not null enable
);

