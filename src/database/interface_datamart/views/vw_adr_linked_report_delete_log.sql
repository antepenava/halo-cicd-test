create or replace force editionable view interface_datamart.vw_adr_linked_report_delete_log (
    pk,
    adr_linked_report_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_c_1_10_r_id as adr_linked_report_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_c_1_10_r_delete_log src;


-- sqlcl_snapshot {"hash":"b384f5c0132e38ec54d7eb9dd128e9ad56be1d78","type":"VIEW","name":"VW_ADR_LINKED_REPORT_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}