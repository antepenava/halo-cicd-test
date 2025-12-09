-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329966724 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_risk_x_rmm_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_risk_x_rmm_delete_log.sql:null:63101f7c8cead4ca7ca7b178cdbcdea4c9512227:create

create or replace force editionable view interface_datamart.vw_gom_risk_x_rmm_delete_log (
    pk,
    gom_risk_x_rmm_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_risk_x_rmm_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_risk_x_rmm_delete_log src;

