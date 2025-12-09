create or replace force editionable view interface_datamart.vw_idap_substance_group_report_hitlist (
    master_id,
    revision,
    adr,
    nsf,
    source_rowid
) as
    select
        src.master_id,
        src.revision,
        src.adr,
        src.nsf,
        src.rowid as source_rowid
    from
        halodb.vw_idap_substance_group_report_hitlist src;


-- sqlcl_snapshot {"hash":"b8d7df0fdb54e526d9f0f12b8ae0f6d90c3bd331","type":"VIEW","name":"VW_IDAP_SUBSTANCE_GROUP_REPORT_HITLIST","schemaName":"INTERFACE_DATAMART","sxml":""}