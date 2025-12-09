-- liquibase formatted sql
-- changeset HALODB:1764329731172 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_atc_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_atc_load.sql:null:2af6bb41cef263383b84e756ac956da19e1b9177:create

create table halodb.whodd_crt_jp_atc_load (
    drug_code            varchar2(11 char),
    atc_code             varchar2(7 char),
    atc_text             varchar2(110 char),
    official             varchar2(1 char),
    official_description varchar2(20 char),
    language_code        varchar2(5 char) default 'EN' not null enable,
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    entity_id            number default 0 not null enable,
    short_version        varchar2(20 char)
)
no inmemory;

