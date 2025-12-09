-- liquibase formatted sql
-- changeset HALODB:1764329732129 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_id_type_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_id_type_load.sql:null:403ae7521886b010310f0a16a34f6fdeb7cde33e:create

create table halodb.whodd_crt_jp_id_type_load (
    id_mapping_type    varchar2(8 char),
    description        varchar2(100 char),
    language_code      varchar2(5 char) default 'EN' not null enable,
    entity_id          number default 0 not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
)
no inmemory;

