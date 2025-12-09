-- liquibase formatted sql
-- changeset HALODB:1764329687467 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mart_org_performance.sql
-- sqlcl_snapshot src/database/halodb/tables/mart_org_performance.sql:null:e101c9e28981be54169bf04d2564dd9c3e1b610e:create

create table halodb.mart_org_performance (
    task_date            date,
    tasks_completed      number,
    tasks_open           number,
    tasks_completed_late number,
    person_name          varchar2(255 char),
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

