-- liquibase formatted sql
-- changeset HALO:1764246555298 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_user_lock_release.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_user_lock_release.sql:null:4b78ddcad71829ba269698a36807ac6d9b256603:create

create or replace procedure halo.gom_user_lock_release (
    p_master_id         in number default null,
    p_user_login_id     varchar2,
    p_unlock_record_ind in number default 0
) is 
------------------------------------------------ 
-- Purpose:            Checks if a user has a lock on a record
-- Input/Output:        
--                     P_MASTER_ID: Record to lock
-- Changes:            1.0, 2021-10-17 PSP, Created (JIRA HAL-164)
--					   2.0, 2023-01-05 AJ, HLP-3098- to release all the locks for a user
--                     3.0, 2024-08-09 GK, HLP-9685 - added looking at session_id inside the GOM_PROCESS_MASTER_USER_LOCKS and GOM_PROCESS_MASTER_USER_LOCKS_RELEASED tables
--                     4.0, 2024-10-21 GK, HLP-10714 - added new p_unlock_record_ind input parameter to allow special call to this procedure to release foreign lock with appropriate user role, as well as now first branch of IF statement
------------------------------------------------  
    l_revision        number;
    l_current_session gom_process_master_user_locks.session_id%type := v('SESSION');
begin
    begin
        l_revision := gom_current_prec_revision(p_master_id);
    exception
        when others then
            null;
    end;
    if
        p_unlock_record_ind = 1
        and p_master_id is not null
        and p_user_login_id is not null
    then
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
                    master_id = p_master_id
                and revision = l_revision;

        delete from gom_process_master_user_locks
        where
                master_id = p_master_id
            and revision = l_revision
            and release_timestamp is null;

    elsif
        p_master_id is not null
        and p_user_login_id is not null
    then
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
                    user_login_id = p_user_login_id
                and master_id = p_master_id
                and revision = l_revision
                and release_timestamp is null
                and session_id = l_current_session;

        delete from gom_process_master_user_locks
        where
                user_login_id = p_user_login_id
            and master_id = p_master_id
            and revision = l_revision
            and release_timestamp is null
            and session_id = l_current_session;

    elsif p_user_login_id is not null then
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
                    user_login_id = p_user_login_id
                and release_timestamp is null
                and session_id = l_current_session;

        delete from gom_process_master_user_locks
        where
                user_login_id = p_user_login_id
            and release_timestamp is null
            and session_id = l_current_session;

    end if;

exception
    when no_data_found then
        null;
end;
/

