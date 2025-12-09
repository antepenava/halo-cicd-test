-- liquibase formatted sql
-- changeset HALODB:1764329689090 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_hlgt_pref_term_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_hlgt_pref_term_load.sql:null:cd52b14af58ceb4c7f918e30b37b92e78e7c278b:create

create table halodb.meddra_hlgt_pref_term_load (
    meddra_version     number(8, 1) not null enable,
    language_code      varchar2(5 char) not null enable,
    hlgt_code          number(8, 0) not null enable,
    hlgt_name          varchar2(4000 char),
    primary_soc_code   number(8, 0),
    hlgt_whoart_code   varchar2(200 char),
    hlgt_harts_code    number(20, 0),
    hlgt_costart_sym   varchar2(500 char),
    hlgt_icd9_code     varchar2(200 char),
    hlgt_icd9cm_code   varchar2(200 char),
    hlgt_icd10_code    varchar2(200 char),
    hlgt_jart_code     varchar2(200 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

