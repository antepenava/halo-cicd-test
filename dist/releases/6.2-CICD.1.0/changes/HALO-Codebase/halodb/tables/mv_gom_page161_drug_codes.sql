-- liquibase formatted sql
-- changeset HALODB:1764329714340 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mv_gom_page161_drug_codes.sql
-- sqlcl_snapshot src/database/halodb/tables/mv_gom_page161_drug_codes.sql:null:bbc9152fd2cbf1998f4efbadc155fbecf81bea4d:create

create table halodb.mv_gom_page161_drug_codes (
    drugcode       varchar2(255 byte),
    child_id       number not null enable,
    child_revision number not null enable,
    entity_id      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

