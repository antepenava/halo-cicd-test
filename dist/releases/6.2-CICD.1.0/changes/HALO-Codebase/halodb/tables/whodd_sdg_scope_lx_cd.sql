-- liquibase formatted sql
-- changeset HALODB:1764329733554 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_sdg_scope_lx_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_sdg_scope_lx_cd.sql:null:c72c04d608f2063022699360bb3c64581a1f1d85:create

create table halodb.whodd_sdg_scope_lx_cd (
    whodd_sdg_scope_lx_cd_id number default halo.seq_whodd_sdg_scope_lx_cd_pk.nextval not null enable,
    whodd_sdg_old_version_id number not null enable,
    whodd_sdg_new_version_id number not null enable,
    scope_lx_id              varchar2(5 char) not null enable,
    cd_type                  varchar2(1 char) not null enable,
    last_modified_date       timestamp(6) not null enable,
    entity_id                number default 1 not null enable
);

