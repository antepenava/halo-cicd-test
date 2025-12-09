-- liquibase formatted sql
-- changeset HALODB:1764329691514 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_hlt_pref_term.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_hlt_pref_term.sql:null:54e904d3f927b69c92a897dc9a820a5ea37ac654:create

create table halodb.meddra_seq_hlt_pref_term (
    meddra_version              number(8, 1) not null enable,
    language_code               varchar2(5 char) not null enable,
    hlt_version_date            date not null enable,
    hlt_action_code             varchar2(1 char) not null enable,
    hlt_mod_fld_num             varchar2(20 char),
    hlt_code                    number not null enable,
    hlt_name                    varchar2(1500 char),
    primary_soc_code            number,
    hlt_whoart_code             varchar2(7 char),
    hlt_harts_code              number,
    hlt_costart_sym             varchar2(21 char),
    hlt_icd9_code               varchar2(8 char),
    hlt_icd9cm_code             varchar2(8 char),
    hlt_icd10_code              varchar2(8 char),
    hlt_jart_code               varchar2(6 char),
    hlt_name_simplified         varchar2(2000 char),
    last_modified_date          timestamp(6) default current_timestamp not null enable,
    entity_id                   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_seq_hlt_pref_term   varchar2(4000 char),
    meddra_seq_hlt_pref_term_id number default halo.seq_meddra_seq_hlt_pref_term_pk.nextval not null enable
);

