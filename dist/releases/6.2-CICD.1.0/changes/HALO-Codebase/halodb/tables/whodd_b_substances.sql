-- liquibase formatted sql
-- changeset HALODB:1764329722738 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_substances.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_substances.sql:null:60d7d22f616a89157eed5fb45142bc692de1eab3:create

create table halodb.whodd_b_substances (
    cas_number               varchar2(10 char),
    language_code            varchar2(2 char),
    substance_name           varchar2(250 char),
    reference_year           varchar2(2 char),
    reference_code           varchar2(4 char),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date       timestamp(6) default current_timestamp not null enable,
    whodd_b_substances_id    number default halo.seq_whodd_b_substances_pk.nextval not null enable,
    whodd_b_version_id       number not null enable,
    substance_name_lang_code varchar2(10 char),
    row_hash                 number(10, 0)
);

