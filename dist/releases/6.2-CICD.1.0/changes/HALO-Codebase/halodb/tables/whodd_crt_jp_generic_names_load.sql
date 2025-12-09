-- liquibase formatted sql
-- changeset HALODB:1764329731491 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_generic_names_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_generic_names_load.sql:null:e7257c093cf4bd9ea0ce5b9ebd471f3ca8afa3ae:create

create table halodb.whodd_crt_jp_generic_names_load (
    drug_code          varchar2(11 char),
    generic_name       varchar2(2000 char),
    language_code      varchar2(5 char) default 'EN' not null enable,
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default 0 not null enable,
    short_version      varchar2(20 char)
)
no inmemory;

