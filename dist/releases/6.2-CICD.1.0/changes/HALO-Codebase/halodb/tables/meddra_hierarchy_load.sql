-- liquibase formatted sql
-- changeset HALODB:1764329688389 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_hierarchy_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_hierarchy_load.sql:null:0e883b21605d6a1e46609c8c38d9bd88f44a6839:create

create table halodb.meddra_hierarchy_load (
    meddra_version       number(8, 1) not null enable,
    language_code        varchar2(5 char) not null enable,
    pt_code              number(8, 0) not null enable,
    hlt_code             number(8, 0) not null enable,
    hlgt_code            number(8, 0) not null enable,
    soc_code             number(8, 0) not null enable,
    pt_name              varchar2(4000 char) not null enable,
    hlt_name             varchar2(4000 char) not null enable,
    hlgt_name            varchar2(4000 char) not null enable,
    soc_name             varchar2(4000 char) not null enable,
    soc_abbrev           varchar2(100 char) not null enable,
    filler1              char(1 byte),
    pt_soc_code          number(8, 0),
    primary_soc_flag     number(1, 0),
    gender_specific_flag number(1, 0),
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

