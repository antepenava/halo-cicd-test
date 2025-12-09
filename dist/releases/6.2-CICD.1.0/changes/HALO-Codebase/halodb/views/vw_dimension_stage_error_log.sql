-- liquibase formatted sql
-- changeset HALODB:1764329885490 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_dimension_stage_error_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_dimension_stage_error_log.sql:null:6aa39d5ec150d0da6250c5688dccc4444c37dcd7:create

create or replace force editionable view halodb.vw_dimension_stage_error_log (
    error_id,
    error_description,
    error_time,
    error_object,
    error_entity_id
) as
    select
        src.error_id,
        src.error_description,
        src.error_time,
        src.error_object,
        src.error_entity_id
    from
        halodb.dimension_stage_error_log src
    where
        src.error_entity_id = 1
        or src.error_entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

