-- liquibase formatted sql
-- changeset HALODB:1764329721023 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_dsource_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_dsource_cd.sql:null:2b6c4266726d750309d53f63a7eb240b71c4d846:create

create table halodb.whodd_b_dsource_cd (
    whodd_b_dsource_cd_id  number default halo.seq_whodd_b_dsource_cd_pk.nextval not null enable,
    whodd_b_old_version_id number not null enable,
    whodd_b_new_version_id number not null enable,
    reference_code         varchar2(5 char) not null enable,
    cd_type                varchar2(1 char) not null enable,
    last_modified_date     timestamp(6) not null enable,
    entity_id              number default 1 not null enable
);

