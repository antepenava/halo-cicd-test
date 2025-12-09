-- liquibase formatted sql
-- changeset HALODB:1764329640434 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\dimension_execution_log.sql
-- sqlcl_snapshot src/database/halodb/tables/dimension_execution_log.sql:null:3a9694c9a17478c914f574d1bf8c661eca18e103:create

create table halodb.dimension_execution_log (
    activity_id          number,
    activity_description varchar2(4000 char),
    activity_time        timestamp(6),
    activity_entity_id   number
);

