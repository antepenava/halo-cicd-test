create or replace force editionable view interface_datamart.vw_gom_system_baseline (
    gom_system_baseline_id,
    area,
    item,
    md5,
    baseline,
    timestamp,
    source_rowid
) as
    select
        src.gom_system_baseline_id,
        src.area,
        src.item,
        src.md5,
        src.baseline,
        src.timestamp,
        src.rowid as source_rowid
    from
        halodb.vw_gom_system_baseline src;


-- sqlcl_snapshot {"hash":"0d465d532e770066b6169198e6768534ffcfeaa8","type":"VIEW","name":"VW_GOM_SYSTEM_BASELINE","schemaName":"INTERFACE_DATAMART","sxml":""}