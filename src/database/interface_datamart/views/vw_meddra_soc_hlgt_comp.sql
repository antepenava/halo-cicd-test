create or replace force editionable view interface_datamart.vw_meddra_soc_hlgt_comp (
    meddra_soc_hlgt_comp_id,
    meddra_version,
    language_code,
    soc_code,
    hlgt_code,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_soc_hlgt_comp_id,
        src.meddra_version,
        src.language_code,
        src.soc_code,
        src.hlgt_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_soc_hlgt_comp src;


-- sqlcl_snapshot {"hash":"579a7a6e977468c407dcc2299dcadfd5b44a50b7","type":"VIEW","name":"VW_MEDDRA_SOC_HLGT_COMP","schemaName":"INTERFACE_DATAMART","sxml":""}