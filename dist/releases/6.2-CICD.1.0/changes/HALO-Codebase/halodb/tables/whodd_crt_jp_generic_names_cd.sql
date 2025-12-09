-- liquibase formatted sql
-- changeset HALODB:1764329731325 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_generic_names_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_generic_names_cd.sql:null:d67f629398610abeb5583846364eacded7571e33:create

create table halodb.whodd_crt_jp_generic_names_cd (
    whodd_crt_jp_generic_names_cd_id number default halo.seq_whodd_crt_jp_generic_names_cd_pk.nextval not null enable,
    whodd_crt_jp_old_version_id      number not null enable,
    whodd_crt_jp_new_version_id      number not null enable,
    drug_code                        varchar2(11 char) not null enable,
    cd_type                          varchar2(1 char) not null enable,
    last_modified_date               timestamp(6) not null enable,
    entity_id                        number default 1 not null enable
);

