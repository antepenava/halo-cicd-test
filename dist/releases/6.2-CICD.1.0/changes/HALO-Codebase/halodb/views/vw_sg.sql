-- liquibase formatted sql
-- changeset HALODB:1764329939858 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_sg.sql
-- sqlcl_snapshot src/database/halodb/views/vw_sg.sql:null:55945dc3ccb6faf0e6a704954ca2f90e56108b59:create

create or replace force editionable view halodb.vw_sg (
    id,
    status
) as
    select
        src.id,
        src.status
    from
        halodb.sg src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

