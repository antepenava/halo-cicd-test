-- liquibase formatted sql
-- changeset HALODB:1764329689910 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_low_level_term_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_low_level_term_load.sql:null:6f19712677b8e59e8038923865f9060989c0b366:create

create table halodb.meddra_low_level_term_load (
    meddra_version     number(8, 1) not null enable,
    language_code      varchar2(5 char) not null enable,
    llt_code           number(8, 0) not null enable,
    llt_name           varchar2(4000 char),
    pt_code            number(8, 0),
    llt_whoart_code    varchar2(200 char),
    llt_harts_code     number(20, 0),
    llt_costart_sym    varchar2(500 char),
    llt_icd9_code      varchar2(200 char),
    llt_icd9cm_code    varchar2(200 char),
    llt_icd10_code     varchar2(200 char),
    llt_currency       varchar2(20 char),
    llt_jart_code      varchar2(200 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

