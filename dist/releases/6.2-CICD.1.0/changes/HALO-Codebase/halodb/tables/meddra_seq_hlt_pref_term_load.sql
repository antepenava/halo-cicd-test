-- liquibase formatted sql
-- changeset HALODB:1764329691688 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_hlt_pref_term_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_hlt_pref_term_load.sql:null:83e150018f8ec83d9a2b27bc68c3338e04da4eba:create

create table halodb.meddra_seq_hlt_pref_term_load (
    meddra_version      number(8, 1) not null enable,
    language_code       varchar2(5 char) not null enable,
    hlt_version_date    date not null enable,
    hlt_action_code     varchar2(1 char) not null enable,
    hlt_mod_fld_num     varchar2(20 char),
    hlt_code            number not null enable,
    hlt_name            varchar2(4000 char),
    primary_soc_code    number,
    hlt_whoart_code     varchar2(7 char),
    hlt_harts_code      number,
    hlt_costart_sym     varchar2(21 char),
    hlt_icd9_code       varchar2(8 char),
    hlt_icd9cm_code     varchar2(8 char),
    hlt_icd10_code      varchar2(8 char),
    hlt_jart_code       varchar2(6 char),
    hlt_name_simplified varchar2(2000 char),
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

