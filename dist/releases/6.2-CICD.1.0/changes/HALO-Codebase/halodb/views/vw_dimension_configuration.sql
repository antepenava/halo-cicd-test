-- liquibase formatted sql
-- changeset HALODB:1764329885191 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_dimension_configuration.sql
-- sqlcl_snapshot src/database/halodb/views/vw_dimension_configuration.sql:null:0de33febc051e592257d88dcd9594e2ce78cbc77:create

create or replace force editionable view halodb.vw_dimension_configuration (
    parameter,
    value,
    entity_id
) as
    select
        src.parameter,
        src.value,
        src.entity_id
    from
        halodb.dimension_configuration src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

