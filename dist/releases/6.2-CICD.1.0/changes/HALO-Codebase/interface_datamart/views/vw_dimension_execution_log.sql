-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329955088 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_dimension_execution_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_dimension_execution_log.sql:null:49a0691302d38a33f7e956c27b622ee4dc2eb7a9:create

create or replace force editionable view interface_datamart.vw_dimension_execution_log (
    activity_entity_id,
    activity_id,
    activity_description,
    activity_time,
    source_rowid
) as
    select
        src.activity_entity_id,
        src.activity_id,
        src.activity_description,
        src.activity_time,
        src.rowid as source_rowid
    from
        halodb.vw_dimension_execution_log src;

