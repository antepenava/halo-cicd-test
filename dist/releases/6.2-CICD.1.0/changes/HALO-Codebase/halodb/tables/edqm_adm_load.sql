-- liquibase formatted sql
-- changeset HALODB:1764329640802 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\edqm_adm_load.sql
-- sqlcl_snapshot src/database/halodb/tables/edqm_adm_load.sql:null:41671a100534e2a8f5702c6b12b4c20d9c46b662:create

create table halodb.edqm_adm_load (
    expanded_code varchar2(2000 char),
    status        varchar2(2000 char),
    term          varchar2(2000 char),
    domain        varchar2(2000 char),
    entity_id     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
no inmemory
    parallel;

