-- liquibase formatted sql
-- changeset HALODB:1764329905762 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_risk_x_rmm.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_risk_x_rmm.sql:null:264d26bfedbddd85086beeec22f74bc73cea6c10:create

create or replace force editionable view halodb.vw_gom_risk_x_rmm (
    rxr_id,
    rxr_riskid,
    rxr_rmmid,
    risk_revision,
    rmm_revision,
    last_modified_date,
    entity_id
) as
    select
        src.rxr_id,
        src.rxr_riskid,
        src.rxr_rmmid,
        src.risk_revision,
        src.rmm_revision,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_risk_x_rmm src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

