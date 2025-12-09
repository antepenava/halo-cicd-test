-- liquibase formatted sql
-- changeset HALODB:1764329726299 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_organization_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_organization_cd.sql:null:bb294be0a6443196cdc4a162e48fafa47557f8cd:create

create table halodb.whodd_c_organization_cd (
    whodd_c_organization_cd_id number default halo.seq_whodd_c_organization_cd_pk.nextval not null enable,
    whodd_c_old_version_id     number not null enable,
    whodd_c_new_version_id     number not null enable,
    organization_id            varchar2(10 char) not null enable,
    cd_type                    varchar2(1 char) not null enable,
    last_modified_date         timestamp(6) not null enable,
    entity_id                  number default 1 not null enable
);

