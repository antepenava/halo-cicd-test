-- liquibase formatted sql
-- changeset HALODB:1764329731250 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_generic_names.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_generic_names.sql:null:089cd2f0235a8d3ae6a5f8943e987e27cd9e4f97:create

create table halodb.whodd_crt_jp_generic_names (
    drug_code                     varchar2(11 char),
    generic_name                  varchar2(1000 char),
    language_code                 varchar2(5 char) default 'EN' not null enable,
    last_modified_date            timestamp(6) default current_timestamp not null enable,
    entity_id                     number default 0 not null enable,
    whodd_crt_jp_generic_names_id number default halo.seq_whodd_crt_jp_generic_names_pk.nextval not null enable,
    whodd_crt_jp_version_id       number not null enable,
    row_hash                      number(10, 0)
)
no inmemory;

