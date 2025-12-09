-- liquibase formatted sql
-- changeset HALODB:1764329720095 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_atc_text.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_atc_text.sql:null:eb6e2fa00baad7826ce8579f52e078e9da598d2f:create

create table halodb.whodd_b_atc_text (
    atc_code            varchar2(7 char),
    atc_level           varchar2(1 char),
    atc_text            varchar2(110 char),
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    language_code       varchar2(2 char),
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    whodd_b_atc_text_id number default halo.seq_whodd_b_atc_text_pk.nextval not null enable,
    whodd_b_version_id  number not null enable,
    row_hash            number(10, 0)
);

