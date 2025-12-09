-- liquibase formatted sql
-- changeset HALODB:1764329731821 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_id_mapping_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_id_mapping_load.sql:null:52920f918d4a11d9d00934fe1429e709fa7cbf3c:create

create table halodb.whodd_crt_jp_id_mapping_load (
    id_mapping_type_1  varchar2(8 char),
    id_1               varchar2(32 char),
    id_mapping_type_2  varchar2(8 char),
    id_2               varchar2(32 char),
    dictionary_type    varchar2(10 char),
    language_code      varchar2(5 char) default 'EN' not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default 0 not null enable,
    short_version      varchar2(20 char)
)
no inmemory;

