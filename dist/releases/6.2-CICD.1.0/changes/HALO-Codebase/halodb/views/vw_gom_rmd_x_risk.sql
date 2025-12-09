-- liquibase formatted sql
-- changeset HALODB:1764329905886 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_rmd_x_risk.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_rmd_x_risk.sql:null:5463d0ba222ed7fd24b10f4771762fce3226a2ba:create

create or replace force editionable view halodb.vw_gom_rmd_x_risk (
    rxr_id,
    rxr_rmdid,
    rxr_riskid,
    risk_revision,
    rmd_revision,
    last_modified_date,
    entity_id
) as
    select
        src.rxr_id,
        src.rxr_rmdid,
        src.rxr_riskid,
        src.risk_revision,
        src.rmd_revision,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_rmd_x_risk src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

