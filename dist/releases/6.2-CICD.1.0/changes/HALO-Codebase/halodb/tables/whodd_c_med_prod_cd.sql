-- liquibase formatted sql
-- changeset HALODB:1764329725664 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_med_prod_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_med_prod_cd.sql:null:589727b5107bf249ffeeebe768d98c8497149263:create

create table halodb.whodd_c_med_prod_cd (
    whodd_c_med_prod_cd_id number default halo.seq_whodd_c_med_prod_cd_pk.nextval not null enable,
    whodd_c_old_version_id number not null enable,
    whodd_c_new_version_id number not null enable,
    med_prod_id            varchar2(10 char) not null enable,
    cd_type                varchar2(1 char) not null enable,
    last_modified_date     timestamp(6) not null enable,
    entity_id              number default 1 not null enable
);

