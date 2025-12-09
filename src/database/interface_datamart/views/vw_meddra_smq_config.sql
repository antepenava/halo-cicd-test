create or replace force editionable view interface_datamart.vw_meddra_smq_config (
    meddra_smq_config_id,
    smq_name,
    comment_smq_config,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_smq_config_id,
        src.smq_name,
        src.comment_smq_config,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_smq_config src;


-- sqlcl_snapshot {"hash":"1525b2703fc9616472384e9f4ffbaf036043eccc","type":"VIEW","name":"VW_MEDDRA_SMQ_CONFIG","schemaName":"INTERFACE_DATAMART","sxml":""}