-- liquibase formatted sql
-- changeset HALODB:1764329722950 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_substances_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_substances_load.sql:null:b7fe5c65750d56ed2f0f16e1839eb0a78dcc9bf9:create

create table halodb.whodd_b_substances_load (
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
    short_version            varchar2(20 char),
    substance_name_lang_code varchar2(10 char)
);

