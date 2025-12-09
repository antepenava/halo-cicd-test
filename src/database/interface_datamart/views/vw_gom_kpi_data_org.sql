create or replace force editionable view interface_datamart.vw_gom_kpi_data_org (
    orgentity_id,
    process_id,
    wf_id,
    allinstances,
    css,
    kpi_high,
    kpi_low,
    notok,
    ok_pct,
    orgentity,
    process,
    source_rowid
) as
    select
        src.orgentity_id,
        src.process_id,
        src.wf_id,
        src.allinstances,
        src.css,
        src.kpi_high,
        src.kpi_low,
        src.notok,
        src.ok_pct,
        src.orgentity,
        src.process,
        src.rowid as source_rowid
    from
        halodb.vw_gom_kpi_data_org src;


-- sqlcl_snapshot {"hash":"ebb2777d987d7329472b591b5adc6ed989c3667d","type":"VIEW","name":"VW_GOM_KPI_DATA_ORG","schemaName":"INTERFACE_DATAMART","sxml":""}