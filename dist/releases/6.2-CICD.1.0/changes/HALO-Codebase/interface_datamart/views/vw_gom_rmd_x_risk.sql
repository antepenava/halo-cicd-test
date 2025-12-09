-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329966781 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_rmd_x_risk.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_rmd_x_risk.sql:null:81bca1879932d39b09180c420e343709ea2fff3a:create

create or replace force editionable view interface_datamart.vw_gom_rmd_x_risk (
    gom_rmd_x_risk_id,
    rxr_rmdid,
    rxr_riskid,
    risk_revision,
    rmd_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.rxr_id as gom_rmd_x_risk_id,
        src.rxr_rmdid,
        src.rxr_riskid,
        src.risk_revision,
        src.rmd_revision,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_rmd_x_risk src;

