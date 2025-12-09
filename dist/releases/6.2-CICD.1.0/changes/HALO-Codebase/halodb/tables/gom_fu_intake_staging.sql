-- liquibase formatted sql
-- changeset HALODB:1764329661588 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_fu_intake_staging.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_fu_intake_staging.sql:null:0c2f2c0843ace81f79724e8f03c3f18973a66e51:create

create table halodb.gom_fu_intake_staging (
    collection_id number,
    table_name    varchar2(100 char),
    pk            number,
    label         varchar2(4000 char),
    columnname    varchar2(4000 char),
    sql_stmt      clob,
    "UPDATE"      varchar2(100 char),
    existing      clob,
    follow_up     clob,
    accepted      number(1, 0),
    entity_id     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

alter table halodb.gom_fu_intake_staging
    add constraint gom_fu_intake_staging_pk_nn check ( pk is not null ) enable;

