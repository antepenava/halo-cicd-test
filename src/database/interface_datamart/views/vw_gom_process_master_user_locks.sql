create or replace force editionable view interface_datamart.vw_gom_process_master_user_locks (
    gom_process_master_user_locks_id,
    user_login_id,
    session_id,
    master_id,
    revision,
    lock_timestamp,
    release_timestamp,
    source_rowid
) as
    select
        src.gom_process_master_user_locks_id,
        src.user_login_id,
        src.session_id,
        src.master_id,
        src.revision,
        src.lock_timestamp,
        src.release_timestamp,
        src.rowid as source_rowid
    from
        halodb.vw_gom_process_master_user_locks src;


-- sqlcl_snapshot {"hash":"88d2b62691addca50a65323d1539ac48c86168a6","type":"VIEW","name":"VW_GOM_PROCESS_MASTER_USER_LOCKS","schemaName":"INTERFACE_DATAMART","sxml":""}