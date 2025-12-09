create or replace force editionable view interface_datamart.vw_report_signal_config_det (
    parameter,
    value,
    source_rowid
) as
    select
        src.parameter,
        src.value,
        src.rowid as source_rowid
    from
        halodb.vw_report_signal_config_det src;


-- sqlcl_snapshot {"hash":"2ca54ddd5bfa9abece5695bcf61c46017bf7cbd5","type":"VIEW","name":"VW_REPORT_SIGNAL_CONFIG_DET","schemaName":"INTERFACE_DATAMART","sxml":""}