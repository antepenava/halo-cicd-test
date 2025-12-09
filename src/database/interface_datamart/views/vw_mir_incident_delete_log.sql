create or replace force editionable view interface_datamart.vw_mir_incident_delete_log (
    pk,
    mir_incident_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_incident_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_incident_delete_log src;


-- sqlcl_snapshot {"hash":"9bd777b674ccc85266692487ebb9232d3283f3bb","type":"VIEW","name":"VW_MIR_INCIDENT_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}