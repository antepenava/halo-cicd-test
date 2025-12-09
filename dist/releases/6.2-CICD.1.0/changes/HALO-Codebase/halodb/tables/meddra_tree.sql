-- liquibase formatted sql
-- changeset HALODB:1764329695277 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_tree.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_tree.sql:null:fb22d343002ee83c9f0b4e21617cefe056d4a540:create

create table halodb.meddra_tree (
    meddra_tree_id       number default halo.seq_meddra_tree_pk.nextval not null enable,
    fk_parent            number,
    meddra_version       number(8, 1) not null enable,
    language_code        varchar2(5 char) not null enable,
    meddra_level         number,
    meddra_code          number not null enable,
    parent_code          number,
    term                 varchar2(1500 char) not null
        enable novalidate,
    term_simplified      varchar2(1500 char),
    whoart_code          varchar2(7 char),
    harts_code           number(20, 0),
    costart_sym          varchar2(21 char),
    icd9_code            varchar2(8 char),
    icd9cm_code          varchar2(8 char),
    icd10_code           varchar2(8 char),
    currency             varchar2(1 char),
    jart_code            varchar2(6 char),
    gender_specific_flag number,
    serious_flag         number,
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

