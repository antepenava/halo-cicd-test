create or replace force editionable view interface_datamart.vw_gom_risk_x_rmm (
    gom_risk_x_rmm_id,
    rxr_riskid,
    rxr_rmmid,
    risk_revision,
    rmm_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.rxr_id as gom_risk_x_rmm_id,
        src.rxr_riskid,
        src.rxr_rmmid,
        src.risk_revision,
        src.rmm_revision,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_risk_x_rmm src;


-- sqlcl_snapshot {"hash":"acc15ba6b733c080d22d59f41bfee39a1720a7e0","type":"VIEW","name":"VW_GOM_RISK_X_RMM","schemaName":"INTERFACE_DATAMART","sxml":""}