create or replace force editionable view interface_datamart.vw_gom_rmd_x_rmm (
    gom_rmd_x_rmm_id,
    rxr_rmdid,
    rxr_rmmid,
    rmd_revision,
    rmm_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.rxr_id as gom_rmd_x_rmm_id,
        src.rxr_rmdid,
        src.rxr_rmmid,
        src.rmd_revision,
        src.rmm_revision,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_rmd_x_rmm src;


-- sqlcl_snapshot {"hash":"b0ba035b40d66c43a97024f8f2b781d8734820d9","type":"VIEW","name":"VW_GOM_RMD_X_RMM","schemaName":"INTERFACE_DATAMART","sxml":""}