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


-- sqlcl_snapshot {"hash":"452b4ff0cd16a307d94606a9bd0874cdd0ba5bc5","type":"VIEW","name":"VW_GOM_RMD_X_RISK_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}