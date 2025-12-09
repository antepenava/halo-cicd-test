-- liquibase formatted sql
-- changeset HALO:1764324950883 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_remove_expired_case_locks.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_remove_expired_case_locks.sql:null:73838b89f6070c05320fc205b0dd0754f053d9ee:create

create or replace procedure halo.gom_remove_expired_case_locks as
------------------------------------------------ 
-- Purpose:            Delete user locks if the user has not been active in the system for half an hour
-- Input/Output:       
-- Changes:            1.0, 23-05-2021, PSP (HALO 3.0)
--                     2.0, 09-08-2024, GK, HLP-9685 - added selecting/adding session_id inside the GOM_PROCESS_MASTER_USER_LOCKS and GOM_PROCESS_MASTER_USER_LOCKS_RELEASED tables
--                     2.1, 09-08-2024, GK, HLP-9685 - added looking at the activity inside the APEX_WORKSPACE_ACTIVITY_LOG table, as well as adding call to GOM_SET_SESSION_TZ
------------------------------------------------  
    l_expiry number := 48; -- day / l_expiry (i.e. 24 = one hour is the expiry)
begin
    gom_set_session_tz();
    
    -- Release locks
    insert into gom_process_master_user_locks_released (
        user_login_id,
        master_id,
        revision,
        lock_timestamp,
        release_timestamp,
        session_id
    )
        select
            user_login_id,
            master_id,
            revision,
            lock_timestamp,
            current_timestamp,
            session_id
        from
            gom_process_master_user_locks
        where
            release_timestamp is null
    -- User not active within expiry window - release lock
            and ( user_login_id not in (
                select
                    apex_user
                from
                    apex_workspace_log_summary_usr
                where
                        current_timestamp - last_view < current_timestamp - ( current_timestamp - ( 1 / l_expiry ) )
                    and apex_user not in ( 'PUBLIC', 'nobody' )
            )
                  or (
                select
                    extract(day from(systimestamp - max(wal.view_timestamp))) * 24 * 60 + extract(hour from(systimestamp - max(wal.view_timestamp
                    ))) * 60 + extract(minute from(systimestamp - max(wal.view_timestamp))) as minutes_difference
                from
                    apex_workspace_activity_log wal
                where
                        wal.apex_user = user_login_id
                    and wal.apex_session_id = session_id
            ) > 30 )
            and entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');
	
    -- Delete from lock tables
    delete from gom_process_master_user_locks
    where
        release_timestamp is null
    -- User not active within expiry window - release lock
        and ( user_login_id not in (
            select
                apex_user
            from
                apex_workspace_log_summary_usr
            where
                    current_timestamp - last_view < current_timestamp - ( current_timestamp - ( 1 / l_expiry ) )
                and apex_user not in ( 'PUBLIC', 'nobody' )
        )
              or (
            select
                extract(day from(systimestamp - max(wal.view_timestamp))) * 24 * 60 + extract(hour from(systimestamp - max(wal.view_timestamp
                ))) * 60 + extract(minute from(systimestamp - max(wal.view_timestamp))) as minutes_difference
            from
                apex_workspace_activity_log wal
            where
                    wal.apex_user = user_login_id
                and wal.apex_session_id = session_id
        ) > 30 )
        and entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

    commit;
end;
/

