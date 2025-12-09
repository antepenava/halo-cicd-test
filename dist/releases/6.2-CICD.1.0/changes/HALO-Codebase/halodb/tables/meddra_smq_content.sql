-- liquibase formatted sql
-- changeset HALODB:1764329693340 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_smq_content.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_smq_content.sql:null:f8d92296f0ead7bb6ec3a3f775ba5e2f737e277a:create

create table halodb.meddra_smq_content (
    meddra_smq_content_id      number default halo.seq_meddra_smq_content_pk.nextval not null enable,
    meddra_version             number(8, 1) not null enable,
    language_code              varchar2(5 char) not null enable,
    smq_code                   number(20, 0) not null enable,
    term_code                  number(20, 0) not null enable,
    term_level                 number(20, 0) not null enable,
    term_scope                 number(20, 0) not null enable,
    term_category              varchar2(1 char) not null enable,
    term_weight                number(20, 0) not null enable,
    term_status                varchar2(1 char) not null enable,
    term_addition_version      varchar2(5 char) not null enable,
    term_last_modified_version varchar2(5 char) not null enable,
    last_modified_date         timestamp(6) default current_timestamp not null enable,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    comment_smq_content        varchar2(4000 char)
)
    parallel;

