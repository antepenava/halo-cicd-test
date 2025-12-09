create or replace force editionable view interface_datamart.vw_mir_similar_incidents_delete_log (
    pk,
    mir_similar_incidents_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_similar_incidents_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_similar_incidents_delete_log src;


-- sqlcl_snapshot {"hash":"7b5169bd164f9b896d211da267bf71c239cdf046","type":"VIEW","name":"VW_MIR_SIMILAR_INCIDENTS_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}