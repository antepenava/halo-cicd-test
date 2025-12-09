-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329966837 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_rmd_x_risk_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_rmd_x_risk_delete_log.sql:null:452b4ff0cd16a307d94606a9bd0874cdd0ba5bc5:create

create or replace force editionable view interface_datamart.vw_gom_rmd_x_risk_delete_log (
    pk,
    gom_rmd_x_risk_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_rmd_x_risk_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_rmd_x_risk_delete_log src;

