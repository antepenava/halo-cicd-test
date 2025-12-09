-- liquibase formatted sql
-- changeset HALODB:1764329732852 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg_cd.sql:null:ca90cb40c1bb0f04ea54f32ef5bc8e4d9e5856f7:create

create table halodb.whodd_sdg_cd (
    whodd_sdg_cd_id          number default halo.seq_whodd_sdg_cd_pk.nextval not null enable,
    whodd_sdg_old_version_id number not null enable,
    whodd_sdg_new_version_id number not null enable,
    group_id                 number not null enable,
    cd_type                  varchar2(1 char) not null enable,
    last_modified_date       timestamp(6) not null enable,
    entity_id                number default 1 not null enable
);

