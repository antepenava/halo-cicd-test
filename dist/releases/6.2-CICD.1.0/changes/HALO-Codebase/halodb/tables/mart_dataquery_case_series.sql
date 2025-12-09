-- liquibase formatted sql
-- changeset HALODB:1764329686493 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mart_dataquery_case_series.sql
-- sqlcl_snapshot src/database/halodb/tables/mart_dataquery_case_series.sql:null:174c544bc4d92d1bf778c9cd5205234473d457e1:create

create table halodb.mart_dataquery_case_series (
    run_master_id     number,
    run_revision      number,
    case_master_id    number,
    case_revision     number,
    comments          varchar2(4000 char),
    category          varchar2(100 char),
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    source_system_ref varchar2(60 byte)
);

