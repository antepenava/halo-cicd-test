-- liquibase formatted sql
-- changeset HALODB:1764329731974 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_id_type_cd.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_id_type_cd.sql:null:5a1817b99228d3f982769be9240db668e248a4d4:create

create table halodb.whodd_crt_jp_id_type_cd (
    whodd_crt_jp_id_type_cd_id  number default halo.seq_whodd_crt_jp_id_type_cd_pk.nextval not null enable,
    whodd_crt_jp_old_version_id number not null enable,
    whodd_crt_jp_new_version_id number not null enable,
    id_mapping_type             varchar2(8 char) not null enable,
    cd_type                     varchar2(1 char) not null enable,
    last_modified_date          timestamp(6) not null enable,
    entity_id                   number default 1 not null enable
);

