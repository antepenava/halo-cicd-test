-- liquibase formatted sql
-- changeset HALO:1764246513673 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_process_user_lock_add.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_process_user_lock_add.sql:null:3f64aa6b900efabdbbea6f9c63d14a4dd6645e2b:create

create or replace procedure halo.gom_process_user_lock_add (
    p_master_id     in number,
    v_user_login_id varchar2
) is 
------------------------------------------------ 
-- Purpose:            Checks if a user has a lock on a record
-- Input/Output:        
--                     P_MASTER_ID: Record to lock
-- Changes:            1.0, 2021-10-17 PSP, Created (JIRA HAL-164)
--					   2.0, 2023-01-05 AJ, HLP-3204-User has locked the case 2 times
--					   3.0, 2024-08-09 GK, HLP-9685 - added selecting/adding session_id inside the GOM_PROCESS_MASTER_USER_LOCKS and GOM_PROCESS_MASTER_USER_LOCKS_RELEASED tables
------------------------------------------------  
    l_user_lock       varchar(500);
    l_revision        number := gom_current_prec_revision(p_master_id);
    l_current_session gom_process_master_user_locks.session_id%type := v('SESSION');
begin
    l_user_lock := gom_process_user_lock_state(p_master_id);
    if
        nvl(l_user_lock, '') != nvl(v_user_login_id, '')
        and l_user_lock is not null
    then 
            -- Read only lock
        insert into gom_process_master_user_locks_released (
            lock_timestamp,
            release_timestamp,
            user_login_id,
            master_id,
            revision,
            session_id
        ) values ( current_timestamp,
                   current_timestamp,
                   v_user_login_id,
                   p_master_id,
                   l_revision,
                   l_current_session );

    elsif l_user_lock is null then
            --Write lock
        insert into gom_process_master_user_locks (
            lock_timestamp,
            user_login_id,
            master_id,
            revision,
            session_id
        )
            select
                current_timestamp,
                v_user_login_id,
                p_master_id,
                l_revision,
                l_current_session
            from
                dual
            where
                not exists (
                    select
                        1
                    from
                        gom_process_master_user_locks
                    where
                            master_id = p_master_id
                        and revision = l_revision
                        and nvl(user_login_id, v_user_login_id) = v_user_login_id
                        and release_timestamp is null
                        and session_id = l_current_session
                );

    end if;

end;
/

