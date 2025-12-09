create or replace force editionable view interface_datamart.vw_gom_process_master_user_locks_released (
    gom_process_master_user_locks_released_id,
    user_login_id,
    session_id,
    master_id,
    revision,
    lock_timestamp,
    release_timestamp,
    source_rowid
) as
    select
        src.gom_process_master_user_locks_released_id,
        src.user_login_id,
        src.session_id,
        src.master_id,
        src.revision,
        src.lock_timestamp,
        src.release_timestamp,
        src.rowid as source_rowid
    from
        halodb.vw_gom_process_master_user_locks_released src;


-- sqlcl_snapshot {"hash":"bffc2c8c8991f0b35c15b00ff117a0eeb30245f2","type":"VIEW","name":"VW_GOM_PROCESS_MASTER_USER_LOCKS_RELEASED","schemaName":"INTERFACE_DATAMART","sxml":""}