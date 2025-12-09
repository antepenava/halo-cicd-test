create or replace force editionable view interface_datamart.vw_mir_similar_incidents_period_delete_log (
    pk,
    mir_similar_incidents_period_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_similar_incidents_period_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_similar_incidents_period_delete_log src;


-- sqlcl_snapshot {"hash":"9d20d140a8009c57d5223d0a39bb03b64f9bbebf","type":"VIEW","name":"VW_MIR_SIMILAR_INCIDENTS_PERIOD_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}