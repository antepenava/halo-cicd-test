-- liquibase formatted sql
-- changeset HALODB:1764329689768 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_low_level_term.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_low_level_term.sql:null:268991da2931457a7b129d8ad6c43956258f6f46:create

create table halodb.meddra_low_level_term (
    meddra_version           number(8, 1) not null enable,
    language_code            varchar2(5 char) not null enable,
    llt_code                 number(8, 0) not null enable,
    llt_name                 varchar2(1500 char),
    pt_code                  number(8, 0),
    llt_whoart_code          varchar2(7 char),
    llt_harts_code           number(20, 0),
    llt_costart_sym          varchar2(21 char),
    llt_icd9_code            varchar2(8 char),
    llt_icd9cm_code          varchar2(8 char),
    llt_icd10_code           varchar2(8 char),
    llt_currency             varchar2(1 char),
    llt_jart_code            varchar2(6 char),
    last_modified_date       timestamp(6) default current_timestamp not null enable,
    llt_name_simplified      varchar2(1500 char),
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_low_level_term   varchar2(1500 char),
    meddra_low_level_term_id number default ( halo.seq_meddra_low_level_term_pk.nextval ) not null enable
)
    parallel;

