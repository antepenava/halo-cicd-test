-- liquibase formatted sql
-- changeset HALODB:1764329714752 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\pdf_poc.sql
-- sqlcl_snapshot src/database/halodb/tables/pdf_poc.sql:null:6a1ade3e00a581cdb3bcedebc29d3feb22bf369d:create

create table halodb.pdf_poc (
    url           varchar2(4000 char),
    pdf_data_json clob,
    pdf_dump_json clob,
    created_at    date default sysdate,
    entity_id     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

