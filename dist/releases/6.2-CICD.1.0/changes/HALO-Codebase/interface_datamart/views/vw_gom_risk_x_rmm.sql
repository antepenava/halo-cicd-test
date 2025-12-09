-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329966668 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_risk_x_rmm.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_risk_x_rmm.sql:null:acc15ba6b733c080d22d59f41bfee39a1720a7e0:create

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

