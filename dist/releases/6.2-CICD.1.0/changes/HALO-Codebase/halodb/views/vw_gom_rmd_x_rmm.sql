-- liquibase formatted sql
-- changeset HALODB:1764329906013 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_rmd_x_rmm.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_rmd_x_rmm.sql:null:c15ffd6dc9a16ca1637e0a8687d13994b77e3c4a:create

create or replace force editionable view halodb.vw_gom_rmd_x_rmm (
    rxr_id,
    rxr_rmdid,
    rxr_rmmid,
    rmd_revision,
    rmm_revision,
    last_modified_date,
    entity_id
) as
    select
        src.rxr_id,
        src.rxr_rmdid,
        src.rxr_rmmid,
        src.rmd_revision,
        src.rmm_revision,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_rmd_x_rmm src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

