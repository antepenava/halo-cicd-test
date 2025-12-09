-- liquibase formatted sql
-- changeset HALODB:1764329731902 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_id_type.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_id_type.sql:null:342688427710cb81bf4306ee81b9a148a4edac48:create

create table halodb.whodd_crt_jp_id_type (
    id_mapping_type         varchar2(8 char),
    description             varchar2(100 char),
    language_code           varchar2(5 char) default 'EN' not null enable,
    last_modified_date      timestamp(6) default current_timestamp not null enable,
    entity_id               number default 0 not null enable,
    whodd_crt_jp_id_type_id number default halo.seq_whodd_crt_jp_id_type_pk.nextval not null enable,
    whodd_crt_jp_version_id number not null enable,
    row_hash                number(10, 0)
)
no inmemory;

