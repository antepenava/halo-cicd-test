-- liquibase formatted sql
-- changeset HALODB:1764329731651 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_id_mapping_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_id_mapping_cd.sql:null:121552dd0fba6714c3bc387d79635df6b457fe8b:create

create table halodb.whodd_crt_jp_id_mapping_cd (
    whodd_crt_jp_id_mapping_cd_id number default halo.seq_whodd_crt_jp_id_mapping_cd_pk.nextval not null enable,
    whodd_crt_jp_old_version_id   number not null enable,
    whodd_crt_jp_new_version_id   number not null enable,
    id_mapping_type_1             varchar2(8 char) not null enable,
    id_1                          varchar2(32 char) not null enable,
    id_mapping_type_2             varchar2(8 char) not null enable,
    id_2                          varchar2(32 char) not null enable,
    dictionary_type               varchar2(10 char),
    cd_type                       varchar2(1 char) not null enable,
    last_modified_date            timestamp(6) not null enable,
    entity_id                     number default 1 not null enable
);

