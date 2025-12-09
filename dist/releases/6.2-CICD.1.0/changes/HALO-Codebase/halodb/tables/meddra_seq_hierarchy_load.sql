-- liquibase formatted sql
-- changeset HALODB:1764329690781 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_seq_hierarchy_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_seq_hierarchy_load.sql:null:e09d891e003a695bc3383e574f85ce9c15c88e2a:create

create table halodb.meddra_seq_hierarchy_load (
    meddra_version       number(8, 1) not null enable,
    language_code        varchar2(5 char) not null enable,
    md_version_date      date not null enable,
    md_action_code       varchar2(1 char) not null enable,
    md_mod_fld_num       varchar2(20 char),
    pt_code              number not null enable,
    hlt_code             number not null enable,
    hlgt_code            number not null enable,
    soc_code             number not null enable,
    pt_name              varchar2(4000 char) not null enable,
    hlt_name             varchar2(4000 char) not null enable,
    hlgt_name            varchar2(4000 char) not null enable,
    soc_name             varchar2(4000 char) not null enable,
    soc_abbrev           varchar2(5 char) not null enable,
    pt_soc_code          number,
    primary_soc_flag     number(1, 0),
    gender_specific_flag number(1, 0),
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
);

