-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329967221 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_rms_x_risk.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_rms_x_risk.sql:null:7aaff04a538c9798f87e23702fbb245e473d4c84:create

create or replace force editionable view interface_datamart.vw_gom_rms_x_risk (
    gom_rms_x_risk_id,
    rxr_rmsid,
    rxr_riskid,
    rms_revision,
    risk_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.rxr_id as gom_rms_x_risk_id,
        src.rxr_rmsid,
        src.rxr_riskid,
        src.rms_revision,
        src.risk_revision,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_rms_x_risk src;

