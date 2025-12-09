create or replace force editionable view interface_datamart.vw_mir_initial_reporter_info_delete_log (
    pk,
    mir_initial_reporter_info_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_initial_reporter_info_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_initial_reporter_info_delete_log src;


-- sqlcl_snapshot {"hash":"f40d072cfcb425081073f0ea3afd6730b7ec71ff","type":"VIEW","name":"VW_MIR_INITIAL_REPORTER_INFO_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}