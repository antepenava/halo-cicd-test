-- liquibase formatted sql
-- changeset HALODB:1764329688952 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_hlgt_pref_term.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_hlgt_pref_term.sql:null:15f8bf00b4be5c6620db87cc2551ca16147d48e6:create

create table halodb.meddra_hlgt_pref_term (
    meddra_version           number(8, 1) not null enable,
    language_code            varchar2(5 char) not null enable,
    hlgt_code                number(8, 0) not null enable,
    hlgt_name                varchar2(1500 char),
    primary_soc_code         number(8, 0),
    hlgt_whoart_code         varchar2(7 char),
    hlgt_harts_code          number(20, 0),
    hlgt_costart_sym         varchar2(21 char),
    hlgt_icd9_code           varchar2(8 char),
    hlgt_icd9cm_code         varchar2(8 char),
    hlgt_icd10_code          varchar2(8 char),
    hlgt_jart_code           varchar2(6 char),
    last_modified_date       timestamp(6) default current_timestamp not null enable,
    hlgt_name_simplified     varchar2(1500 char),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_hlgt_pref_term   varchar2(1500 char),
    meddra_hlgt_pref_term_id number default ( halo.seq_meddra_hlgt_pref_term_pk.nextval ) not null enable
)
    parallel;

