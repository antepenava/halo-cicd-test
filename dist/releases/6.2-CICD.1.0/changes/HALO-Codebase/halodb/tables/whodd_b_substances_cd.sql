-- liquibase formatted sql
-- changeset HALODB:1764329722798 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_substances_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_substances_cd.sql:null:57b01e3d3e3716dd8c95f64efd89be49cfbff07d:create

create table halodb.whodd_b_substances_cd (
    whodd_b_substances_cd_id number default halo.seq_whodd_b_substances_cd_pk.nextval not null enable,
    whodd_b_old_version_id   number not null enable,
    whodd_b_new_version_id   number not null enable,
    cas_number               varchar2(10 char) not null enable,
    substance_name_lang_code varchar2(10 char) not null enable,
    cd_type                  varchar2(1 char) not null enable,
    last_modified_date       timestamp(6) not null enable,
    entity_id                number default 1 not null enable
);

