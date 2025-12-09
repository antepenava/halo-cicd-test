-- liquibase formatted sql
-- changeset HALODB:1764329728450 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_strength_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_strength_cd.sql:null:082f5996d24ca6570286be1252d1c17d3efd1500:create

create table halodb.whodd_c_strength_cd (
    whodd_c_strength_cd_id number default halo.seq_whodd_c_strength_cd_pk.nextval not null enable,
    whodd_c_old_version_id number not null enable,
    whodd_c_new_version_id number not null enable,
    strength_id            varchar2(10 char) not null enable,
    cd_type                varchar2(1 char) not null enable,
    last_modified_date     timestamp(6) not null enable,
    entity_id              number default 1 not null enable
);

