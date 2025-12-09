-- liquibase formatted sql
-- changeset HALODB:1764329729982 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_unit_l_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_unit_l_cd.sql:null:f165ed5711e7f157d3e596f52aa7a796ca4f4b2a:create

create table halodb.whodd_c_unit_l_cd (
    whodd_c_unit_l_cd_id   number default halo.seq_whodd_c_unit_l_cd_pk.nextval not null enable,
    whodd_c_old_version_id number not null enable,
    whodd_c_new_version_id number not null enable,
    unit_id                varchar2(10 char) not null enable,
    cd_type                varchar2(1 char) not null enable,
    last_modified_date     timestamp(6) not null enable,
    entity_id              number default 1 not null enable
);

