-- liquibase formatted sql
-- changeset HALODB:1764329691212 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_hlgt_pref_term_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_hlgt_pref_term_load.sql:null:4d9e088d5e57c77d52d586924a5fffa0d98ec37d:create

create table halodb.meddra_seq_hlgt_pref_term_load (
    meddra_version       number(8, 1) not null enable,
    language_code        varchar2(5 char) not null enable,
    hlgt_version_date    date not null enable,
    hlgt_action_code     varchar2(1 char) not null enable,
    hlgt_mod_fld_num     varchar2(20 char),
    hlgt_code            number not null enable,
    hlgt_name            varchar2(4000 char),
    primary_soc_code     number,
    hlgt_whoart_code     varchar2(7 char),
    hlgt_harts_code      number,
    hlgt_costart_sym     varchar2(21 char),
    hlgt_icd9_code       varchar2(8 char),
    hlgt_icd9cm_code     varchar2(8 char),
    hlgt_icd10_code      varchar2(8 char),
    hlgt_jart_code       varchar2(6 char),
    hlgt_name_simplified varchar2(2000 char),
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

