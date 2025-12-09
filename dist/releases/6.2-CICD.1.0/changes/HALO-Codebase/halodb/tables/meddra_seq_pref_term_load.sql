-- liquibase formatted sql
-- changeset HALODB:1764329692425 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_pref_term_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_pref_term_load.sql:null:3eebd950f6a7f194138d43b66734e147389b41f0:create

create table halodb.meddra_seq_pref_term_load (
    meddra_version       number(8, 1) not null enable,
    language_code        varchar2(5 char) not null enable,
    pt_version_date      date not null enable,
    pt_action_code       varchar2(1 char) not null enable,
    pt_mod_fld_num       varchar2(20 char),
    pt_code              number not null enable,
    pt_name              varchar2(4000 char),
    primary_hlt_code     number,
    soc_code             number,
    pt_soc_code          number,
    pt_whoart_code       varchar2(7 char),
    pt_harts_code        number,
    pt_costart_sym       varchar2(21 char),
    pt_icd9_code         varchar2(8 char),
    pt_icd9cm_code       varchar2(8 char),
    pt_icd10_code        varchar2(8 char),
    pt_jart_code         varchar2(6 char),
    gender_specific_flag number,
    pt_name_simplified   varchar2(2000 char),
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

