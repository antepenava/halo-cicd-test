-- liquibase formatted sql
-- changeset HALODB:1764329692741 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_soc_term.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_soc_term.sql:null:1bafba2050c6d924fa058f8b4837a6a0605e9231:create

create table halodb.meddra_seq_soc_term (
    meddra_version         number(8, 1) not null enable,
    language_code          varchar2(5 char) not null enable,
    soc_version_date       date not null enable,
    soc_action_code        varchar2(1 char) not null enable,
    soc_mod_fld_num        varchar2(20 char),
    soc_code               number not null enable,
    soc_name               varchar2(1500 char),
    soc_abbrev             varchar2(5 char),
    soc_whoart_code        varchar2(7 char),
    soc_harts_code         number,
    soc_costart_sym        varchar2(21 char),
    soc_icd9_code          varchar2(8 char),
    soc_icd9cm_code        varchar2(8 char),
    soc_icd10_code         varchar2(8 char),
    soc_jart_code          varchar2(6 char),
    soc_name_simplified    varchar2(2000 char),
    last_modified_date     timestamp(6) default current_timestamp not null enable,
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_seq_soc_term   varchar2(4000 char),
    meddra_seq_soc_term_id number default halo.seq_meddra_seq_soc_term_pk.nextval not null enable
);

