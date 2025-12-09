-- liquibase formatted sql
-- changeset HALODB:1764329689985 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_pref_term.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_pref_term.sql:null:aea429a5bd570a60f68799d4c26d3b9d4b5d3517:create

create table halodb.meddra_pref_term (
    meddra_version       number(8, 1) not null enable,
    language_code        varchar2(5 char) not null enable,
    pt_code              number(8, 0) not null enable,
    pt_name              varchar2(1500 char),
    primary_hlt_code     number(8, 0),
    pt_soc_code          number(20, 0),
    pt_whoart_code       varchar2(7 char),
    pt_harts_code        number(20, 0),
    pt_costart_sym       varchar2(21 char),
    pt_icd9_code         varchar2(8 char),
    pt_icd9cm_code       varchar2(8 char),
    pt_icd10_code        varchar2(8 char),
    pt_jart_code         varchar2(6 char),
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    gender_specific_flag number,
    pt_name_simplified   varchar2(1500 char),
    serious_flag         number(1, 0),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_pref_term    varchar2(1500 char),
    meddra_pref_term_id  number default ( halo.seq_meddra_pref_term_pk.nextval ) not null enable
)
    parallel;

