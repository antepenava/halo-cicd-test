-- liquibase formatted sql
-- changeset HALODB:1764329885274 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_dimension_execution_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_dimension_execution_log.sql:null:d097eab48b38b86d3934c8328a67995525cf8aea:create

create or replace force editionable view halodb.vw_dimension_execution_log (
    activity_id,
    activity_description,
    activity_time,
    activity_entity_id
) as
    select
        src.activity_id,
        src.activity_description,
        src.activity_time,
        src.activity_entity_id
    from
        halodb.dimension_execution_log src
    where
        src.activity_entity_id = 1
        or src.activity_entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

