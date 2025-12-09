-- liquibase formatted sql
-- changeset HALODB:1764329694520 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_soc_term.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_soc_term.sql:null:7feb1459f885c6bfecd02d976dcb6604d24df433:create

create table halodb.meddra_soc_term (
    meddra_version      number(8, 1) not null enable,
    language_code       varchar2(5 char) not null enable,
    soc_code            number(8, 0) not null enable,
    soc_name            varchar2(4000 char),
    soc_abbrev          varchar2(5 char) not null enable,
    soc_whoart_code     varchar2(7 char),
    soc_harts_code      number(8, 0),
    soc_costart_sym     varchar2(21 char),
    soc_icd9_code       varchar2(8 char),
    soc_icd9cm_code     varchar2(8 char),
    soc_icd10_code      varchar2(8 char),
    soc_jart_code       varchar2(6 char),
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    soc_name_simplified varchar2(4000 char),
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_soc_term    varchar2(4000 char),
    meddra_soc_term_id  number default ( halo.seq_meddra_soc_term_pk.nextval ) not null enable
)
    parallel;

