-- liquibase formatted sql
-- changeset HALODB:1764329906406 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_rms_x_risk.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_rms_x_risk.sql:null:a2e94ab3d64926f6f4ae30332887d66d86c88db2:create

create or replace force editionable view halodb.vw_gom_rms_x_risk (
    rxr_id,
    rxr_rmsid,
    rxr_riskid,
    rms_revision,
    risk_revision,
    last_modified_date,
    entity_id
) as
    select
        src.rxr_id,
        src.rxr_rmsid,
        src.rxr_riskid,
        src.rms_revision,
        src.risk_revision,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_rms_x_risk src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

