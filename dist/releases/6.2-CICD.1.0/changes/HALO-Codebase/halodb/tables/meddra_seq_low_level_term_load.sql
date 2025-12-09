-- liquibase formatted sql
-- changeset HALODB:1764329692166 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_low_level_term_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_low_level_term_load.sql:null:36c3bbe2496e1aafa95ca6210273caf8ab7fd787:create

create table halodb.meddra_seq_low_level_term_load (
    meddra_version      number(8, 1) not null enable,
    language_code       varchar2(5 char) not null enable,
    llt_version_date    date not null enable,
    llt_action_code     varchar2(1 char) not null enable,
    llt_mod_fld_num     varchar2(20 char),
    llt_code            number not null enable,
    llt_name            varchar2(4000 char),
    pt_code             number,
    llt_whoart_code     varchar2(7 char),
    llt_harts_code      number,
    llt_costart_sym     varchar2(21 char),
    llt_icd9_code       varchar2(8 char),
    llt_icd9cm_code     varchar2(8 char),
    llt_icd10_code      varchar2(8 char),
    llt_currency        varchar2(1 char),
    llt_jart_code       varchar2(6 char),
    llt_name_simplified varchar2(2000 char),
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

