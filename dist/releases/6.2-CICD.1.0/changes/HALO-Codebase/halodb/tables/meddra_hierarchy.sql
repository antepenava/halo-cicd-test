-- liquibase formatted sql
-- changeset HALODB:1764329688219 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_hierarchy.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_hierarchy.sql:null:9723ea09c8cc4972df5c2ac083d28c50ef9964b4:create

create table halodb.meddra_hierarchy (
    meddra_version       number(8, 1) not null enable,
    language_code        varchar2(5 char) not null enable,
    pt_code              number(8, 0) not null enable,
    hlt_code             number(8, 0) not null enable,
    hlgt_code            number(8, 0) not null enable,
    soc_code             number(8, 0) not null enable,
    pt_name              varchar2(1500 char) not null enable,
    hlt_name             varchar2(1500 char) not null enable,
    hlgt_name            varchar2(1500 char) not null enable,
    soc_name             varchar2(1500 char) not null enable,
    soc_abbrev           varchar2(5 char) not null enable,
    pt_soc_code          number(8, 0),
    primary_soc_flag     number(1, 0),
    gender_specific_flag number(1, 0),
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_hierarchy    varchar2(1500 char),
    meddra_hierarchy_id  number default ( halo.seq_meddra_hierarchy_pk.nextval ) not null enable
)
    parallel;

