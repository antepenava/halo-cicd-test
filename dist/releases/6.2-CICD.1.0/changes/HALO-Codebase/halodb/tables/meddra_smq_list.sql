-- liquibase formatted sql
-- changeset HALODB:1764329693590 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_smq_list.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_smq_list.sql:null:40e4f07fc3d3049c2e9dff2eef0c71309279b223:create

create table halodb.meddra_smq_list (
    meddra_version      number(8, 1) not null enable,
    language_code       varchar2(5 char) not null enable,
    smq_code            number(20, 0) not null enable,
    smq_name            varchar2(1500 char) not null enable,
    smq_level           number(20, 0) not null enable,
    smq_description     varchar2(4000 char) not null enable,
    smq_source          varchar2(4000 char),
    smq_note            varchar2(4000 char),
    status              varchar2(5 char) not null enable,
    smq_algorithm       varchar2(1500 char) not null enable,
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_smq_list    varchar2(1500 char),
    tc_broad_master_id  number,
    tc_broad_revision   number,
    tc_narrow_master_id number,
    tc_narrow_revision  number,
    meddra_smq_list_id  number default ( halo.seq_meddra_smq_list_pk.nextval ) not null enable
)
    parallel;

