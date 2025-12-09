-- liquibase formatted sql
-- changeset HALODB:1764329885413 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_dimension_refresh.sql
-- sqlcl_snapshot src/database/halodb/views/vw_dimension_refresh.sql:null:125b38eb42c3ce4b23c38c9fd3b6da0091d31701:create

create or replace force editionable view halodb.vw_dimension_refresh (
    master_id,
    revision,
    entity_id,
    master_coreprocess
) as
    select
        src.master_id,
        src.revision,
        src.entity_id,
        src.master_coreprocess
    from
        halodb.dimension_refresh src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

