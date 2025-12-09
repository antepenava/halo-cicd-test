-- liquibase formatted sql
-- changeset HALODB:1764329694678 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_soc_term_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_soc_term_load.sql:null:750622247c3ec703d5fa84a57cc9cb129c2efc2b:create

create table halodb.meddra_soc_term_load (
    meddra_version     number(8, 1) not null enable,
    language_code      varchar2(5 char) not null enable,
    soc_code           number(8, 0) not null enable,
    soc_name           varchar2(4000 char),
    soc_abbrev         varchar2(100 char),
    soc_whoart_code    varchar2(200 char),
    soc_harts_code     number(8, 0),
    soc_costart_sym    varchar2(500 char),
    soc_icd9_code      varchar2(200 char),
    soc_icd9cm_code    varchar2(200 char),
    soc_icd10_code     varchar2(200 char),
    soc_jart_code      varchar2(200 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

