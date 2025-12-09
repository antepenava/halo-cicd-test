-- liquibase formatted sql
-- changeset HALODB:1764329640634 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\dimension_stage_error_log.sql
-- sqlcl_snapshot src/database/halodb/tables/dimension_stage_error_log.sql:null:a5233681ba7bd628b9b55ff105df6cacb569ea0c:create

create table halodb.dimension_stage_error_log (
    error_id          number,
    error_description varchar2(4000 char),
    error_time        timestamp(6),
    error_object      varchar2(4000 char),
    error_entity_id   number
);

