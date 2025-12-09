create or replace force editionable view interface_datamart.vw_mir_reporter_details_delete_log (
    pk,
    mir_reporter_details_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_reporter_details_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_reporter_details_delete_log src;


-- sqlcl_snapshot {"hash":"ba953f0a1706f83ab262f1c524887cd1d4be02d2","type":"VIEW","name":"VW_MIR_REPORTER_DETAILS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}