-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329955294 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_dimension_stage_error_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_dimension_stage_error_log.sql:null:0fa188e1e4bf435537dd1a80d44a5ec6fec64cd6:create

create or replace force editionable view interface_datamart.vw_dimension_stage_error_log (
    error_entity_id,
    error_id,
    error_description,
    error_object,
    error_time,
    source_rowid
) as
    select
        src.error_entity_id,
        src.error_id,
        src.error_description,
        src.error_object,
        src.error_time,
        src.rowid as source_rowid
    from
        halodb.vw_dimension_stage_error_log src;

