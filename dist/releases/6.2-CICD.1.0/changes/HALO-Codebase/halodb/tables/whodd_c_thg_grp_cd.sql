-- liquibase formatted sql
-- changeset HALODB:1764329729188 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_thg_grp_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_thg_grp_cd.sql:null:ab218e52dd3dc008fc799a09afdfdc3046f0d1ce:create

create table halodb.whodd_c_thg_grp_cd (
    whodd_c_thg_grp_cd_id  number default halo.seq_whodd_c_thg_grp_cd_pk.nextval not null enable,
    whodd_c_old_version_id number not null enable,
    whodd_c_new_version_id number not null enable,
    thg_grp_id             varchar2(10 char) not null enable,
    cd_type                varchar2(1 char) not null enable,
    last_modified_date     timestamp(6) not null enable,
    entity_id              number default 1 not null enable
);

