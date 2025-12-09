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


-- sqlcl_snapshot {"hash":"264d26bfedbddd85086beeec22f74bc73cea6c10","type":"VIEW","name":"VW_GOM_RISK_X_RMM","schemaName":"HALODB","sxml":""}