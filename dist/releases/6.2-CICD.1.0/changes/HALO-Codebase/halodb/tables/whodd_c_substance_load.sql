-- liquibase formatted sql
-- changeset HALODB:1764329729009 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_substance_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_substance_load.sql:null:2745a0a79abd8723a275870d4bd94f75fa53b875:create

create table halodb.whodd_c_substance_load (
    substance_id             varchar2(10 char),
    cas_number               varchar2(10 char),
    language_code            varchar2(10 char),
    substance_name           varchar2(250 char),
    reference_year           varchar2(3 char),
    reference_code           varchar2(10 char),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date       timestamp(6) default current_timestamp not null enable,
    short_version            varchar2(20 char),
    substance_name_lang_code varchar2(10 char)
)
    parallel;

