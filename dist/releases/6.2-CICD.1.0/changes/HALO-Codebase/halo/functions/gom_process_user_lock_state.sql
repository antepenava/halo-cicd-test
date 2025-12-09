-- liquibase formatted sql
-- changeset HALO:1764246097926 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_process_user_lock_state.sql
-- sqlcl_snapshot src/database/halo/functions/gom_process_user_lock_state.sql:null:8f64dddd58a4cf1d79de7551f7ff4497e77d7335:create

create or replace function halo.gom_process_user_lock_state (
    p_master_id in number
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Checks if a user has a lock on a record
-- Input/Output:        
--                     P_MASTER_ID: Record to lock
-- Changes:            1.0, 2021-10-17 PSP, Created (JIRA HAL-164)
------------------------------------------------  
    l_user_lock varchar(500);
    l_revision  number := gom_current_prec_revision(p_master_id);
begin
    begin
        if p_master_id is not null then
            select
                user_login_id
            into l_user_lock
            from
                gom_process_master_user_locks
            where
                    master_id = p_master_id
                and revision = l_revision
                and release_timestamp is null;

        else
            return null;
        end if;
    exception
        when no_data_found then
            return null;
    end;

    return l_user_lock;
exception
    when others then
        raise;
end;
/

