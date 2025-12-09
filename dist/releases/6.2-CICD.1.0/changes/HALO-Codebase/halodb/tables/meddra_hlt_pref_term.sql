-- liquibase formatted sql
-- changeset HALODB:1764329689363 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_hlt_pref_term.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_hlt_pref_term.sql:null:a30b16976ba931e304f8026f2e63ee2fd890db01:create

create table halodb.meddra_hlt_pref_term (
    meddra_version          number(8, 1) not null enable,
    language_code           varchar2(5 char) not null enable,
    hlt_code                number(8, 0) not null enable,
    hlt_name                varchar2(1500 char),
    primary_hlgt_code       number(8, 0),
    hlt_whoart_code         varchar2(7 char),
    hlt_harts_code          number(20, 0),
    hlt_costart_sym         varchar2(21 char),
    hlt_icd9_code           varchar2(8 char),
    hlt_icd9cm_code         varchar2(8 char),
    hlt_icd10_code          varchar2(8 char),
    hlt_jart_code           varchar2(6 char),
    last_modified_date      timestamp(6) default current_timestamp not null enable,
    hlt_name_simplified     varchar2(1500 char),
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_hlt_pref_term   varchar2(1500 char),
    meddra_hlt_pref_term_id number default ( halo.seq_meddra_hlt_pref_term_pk.nextval ) not null enable
)
    parallel;

