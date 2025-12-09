create or replace force editionable view interface_datamart.vw_meddra_soc_hlgt_comp_delete_log (
    pk,
    meddra_soc_hlgt_comp_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_soc_hlgt_comp_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_soc_hlgt_comp_delete_log src;


-- sqlcl_snapshot {"hash":"b905e7729ace2adebb4e8560b705461db879fa56","type":"VIEW","name":"VW_MEDDRA_SOC_HLGT_COMP_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}