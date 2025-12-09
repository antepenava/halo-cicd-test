create or replace force editionable view interface_datamart.vw_report_signal_master_list (
    master_id,
    revision,
    source_rowid
) as
    select
        src.master_id,
        src.revision,
        src.rowid as source_rowid
    from
        halodb.vw_report_signal_master_list src;


-- sqlcl_snapshot {"hash":"b9594b36297f61a975db8bfa40f392cefb5238a6","type":"VIEW","name":"VW_REPORT_SIGNAL_MASTER_LIST","schemaName":"INTERFACE_DATAMART","sxml":""}