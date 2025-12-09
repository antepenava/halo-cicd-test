create or replace force editionable view halodb.vw_gom_rmd_x_risk_delete_log (
    pk,
    gom_rmd_x_risk_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_rmd_x_risk_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_rmd_x_risk_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"4f6dc3ab6d45030fdda18f59126c303abcc46dbf","type":"VIEW","name":"VW_GOM_RMD_X_RISK_DELETE_LOG","schemaName":"HALODB","sxml":""}