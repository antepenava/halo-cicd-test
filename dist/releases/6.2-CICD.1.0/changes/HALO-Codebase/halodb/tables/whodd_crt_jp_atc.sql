-- liquibase formatted sql
-- changeset HALODB:1764329730922 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_crt_jp_atc.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_crt_jp_atc.sql:null:0874c76b985c7f1f32114937d34816a7e0a66f55:create

create table halodb.whodd_crt_jp_atc (
    drug_code               varchar2(11 char),
    atc_code                varchar2(7 char),
    atc_text                varchar2(110 char),
    official                varchar2(1 char),
    official_description    varchar2(20 char),
    language_code           varchar2(5 char) default 'EN' not null enable,
    last_modified_date      timestamp(6) default current_timestamp not null enable,
    entity_id               number default 0 not null enable,
    whodd_crt_jp_atc_id     number default halo.seq_whodd_crt_jp_atc_pk.nextval not null enable,
    whodd_crt_jp_version_id number not null enable,
    row_hash                number(10, 0)
)
no inmemory;

