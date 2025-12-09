-- liquibase formatted sql
-- changeset HALODB:1764329693507 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_smq_content_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_smq_content_load.sql:null:eb2d1e3b63d01dd0a0b1df9b5772e8ab4d601770:create

create table halodb.meddra_smq_content_load (
    meddra_version             number(8, 1) not null enable,
    language_code              varchar2(5 char) not null enable,
    smq_code                   number(20, 0) not null enable,
    term_code                  number(20, 0) not null enable,
    term_level                 number(20, 0) not null enable,
    term_scope                 number(20, 0) not null enable,
    term_category              varchar2(20 char) not null enable,
    term_weight                number(20, 0) not null enable,
    term_status                varchar2(20 char) not null enable,
    term_addition_version      varchar2(100 char) not null enable,
    term_last_modified_version varchar2(100 char) not null enable,
    last_modified_date         timestamp(6) default current_timestamp not null enable,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

