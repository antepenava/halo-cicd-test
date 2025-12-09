create or replace force editionable view interface_datamart.vw_mir_trend_delete_log (
    pk,
    mir_trend_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_trend_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_trend_delete_log src;


-- sqlcl_snapshot {"hash":"85d7abd1581581b01afa68fa169dad50207f6519","type":"VIEW","name":"VW_MIR_TREND_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}