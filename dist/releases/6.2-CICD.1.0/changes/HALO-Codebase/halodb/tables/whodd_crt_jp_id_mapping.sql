-- liquibase formatted sql
-- changeset HALODB:1764329731567 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_id_mapping.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_id_mapping.sql:null:6fa12619e662fbe4b383d4cd74292a2ea8debfc9:create

create table halodb.whodd_crt_jp_id_mapping (
    id_mapping_type_1          varchar2(8 char),
    id_1                       varchar2(32 char),
    id_mapping_type_2          varchar2(8 char),
    id_2                       varchar2(32 char),
    dictionary_type            varchar2(10 char),
    language_code              varchar2(5 char) default 'EN' not null enable,
    last_modified_date         timestamp(6) default current_timestamp not null enable,
    entity_id                  number default 0 not null enable,
    whodd_crt_jp_id_mapping_id number default halo.seq_whodd_crt_jp_id_mapping_pk.nextval not null enable,
    whodd_crt_jp_version_id    number not null enable,
    row_hash                   number(10, 0)
)
no inmemory;

