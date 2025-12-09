-- liquibase formatted sql
-- changeset HALODB:1764329714413 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mv_gom_page34_eu_licences.sql
-- sqlcl_snapshot src/database/halodb/tables/mv_gom_page34_eu_licences.sql:null:5865180f42b3b88f142a4731e50759f7c8f760e2:create

create table halodb.mv_gom_page34_eu_licences (
    productfamily_id varchar2(255 char),
    license_no       varchar2(255 byte),
    regions          varchar2(4000 char),
    child_id         number not null enable,
    entity_id        number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

