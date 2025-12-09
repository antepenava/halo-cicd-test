-- liquibase formatted sql
-- changeset HALODB:1764329688051 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_full.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_full.sql:null:7cec76599efddbe93bec2f6edfaad33fb1a204b6:create

create table halodb.meddra_full (
    meddra_version       number(8, 1) not null enable,
    language_code        varchar2(5 char) not null enable,
    soc_code             number(8, 0) not null enable,
    soc_abbrev           varchar2(5 char) not null enable,
    soc_name             varchar2(1500 char) not null enable,
    hlgt_code            number(8, 0) not null enable,
    hlgt_name            varchar2(1500 char) not null enable,
    hlt_code             number(8, 0) not null enable,
    hlt_name             varchar2(1500 char) not null enable,
    pt_code              number(8, 0) not null enable,
    pt_name              varchar2(1500 char) not null enable,
    llt_code             number(8, 0) not null enable,
    llt_name             varchar2(1500 char),
    primary_soc_flag     number(1, 0),
    gender_specific_flag number(1, 0),
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    soc_name_u           varchar2(1500 char),
    hlgt_name_u          varchar2(1500 char),
    hlt_name_u           varchar2(1500 char),
    pt_name_u            varchar2(1500 char),
    llt_name_u           varchar2(1500 char),
    all_names            varchar2(1500 char),
    llt_deprecated_flag  number(1, 0),
    all_names_simplified varchar2(1500 char),
    snomed_ct_code       number,
    snomed_ct_fsn        varchar2(1500 char),
    llt_name_simplified  varchar2(1500 char),
    pt_name_simplified   varchar2(1500 char),
    hlt_name_simplified  varchar2(1500 char),
    hlgt_name_simplified varchar2(1500 char),
    soc_name_simplified  varchar2(1500 char),
    serious_flag         number(1, 0),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    meddra_full_id       number default ( halo.seq_meddra_full_pk.nextval ) not null enable,
    pt_parents_count     number,
    hlt_parents_count    number,
    hlgt_parents_count   number
)
    parallel;

