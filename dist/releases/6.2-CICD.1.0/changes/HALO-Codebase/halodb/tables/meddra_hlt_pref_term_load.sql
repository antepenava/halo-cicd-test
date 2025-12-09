-- liquibase formatted sql
-- changeset HALODB:1764329689492 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_hlt_pref_term_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_hlt_pref_term_load.sql:null:6335019d19c7d21295fcf23c61d828529efaf23a:create

create table halodb.meddra_hlt_pref_term_load (
    meddra_version     number(8, 1) not null enable,
    language_code      varchar2(5 char) not null enable,
    hlt_code           number(8, 0) not null enable,
    hlt_name           varchar2(4000 char),
    primary_hlgt_code  number(8, 0),
    hlt_whoart_code    varchar2(200 char),
    hlt_harts_code     number(20, 0),
    hlt_costart_sym    varchar2(500 char),
    hlt_icd9_code      varchar2(200 char),
    hlt_icd9cm_code    varchar2(200 char),
    hlt_icd10_code     varchar2(200 char),
    hlt_jart_code      varchar2(200 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

