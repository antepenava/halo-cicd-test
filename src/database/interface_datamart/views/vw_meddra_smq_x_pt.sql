create or replace force editionable view interface_datamart.vw_meddra_smq_x_pt (
    meddra_smq_x_pt_id,
    smq_id,
    pt_code,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_smq_x_pt_id,
        src.smq_id,
        src.pt_code,
   --SRC.COMMENT_SMQ_X_PT,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_smq_x_pt src;


-- sqlcl_snapshot {"hash":"9c2f7b6733370c16f913535f1dc7679c844ceb8d","type":"VIEW","name":"VW_MEDDRA_SMQ_X_PT","schemaName":"INTERFACE_DATAMART","sxml":""}