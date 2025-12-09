-- liquibase formatted sql
-- changeset HALODB:1764329640879 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\edqm_phf_load.sql
-- sqlcl_snapshot src/database/halodb/tables/edqm_phf_load.sql:null:306ffe073dfcbf69464892fe05aceb081c258b64:create

create table halodb.edqm_phf_load (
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

