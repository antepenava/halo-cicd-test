-- liquibase formatted sql
-- changeset HALO:1764324112301 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_check_access_on_attributes_explain.sql
-- sqlcl_snapshot src/database/halo/functions/gom_check_access_on_attributes_explain.sql:null:6d997f5a5827f835d1c2adc2d560a8fc6f2a51e1:create

create or replace function halo.gom_check_access_on_attributes_explain (
    p_master_id number
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            This function checks the reason for a record being locked. 
-- Input/Output:       Returns: textual explanation of the reason for the user access 
-- version / Changes:  1.0, 2019-08-16 (PSP) Created 
--                     2.0, 2020-03-29 PSP, Updated to remove master_territory_id (HALO 2.2) 
--                     3.0, 2022-03-12 PSP: Completely re-written to account for the new HALO 4.0 access model.  
--                     3.1, 2022-11-02 psp: https://insife.atlassian.net/browse/HLP-2601 Added factory lock check
--                     3.2, 2024-08-09 GK, HLP-9685 - added checking session_id inside the GOM_PROCESS_MASTER_USER_LOCKS table
------------------------------------------------  
    explanation                varchar2(4000);
    cnt                        number;
    l_revision                 number := gom_current_prec_revision(p_master_id);
    l_current_user             gom_users.user_login_id%type := v('APP_USER');
    l_user_task_access         number;
    l_current_task_instance_id number := gom_wf_current_task_inst_id(p_master_id);
    l_current_session          gom_process_master_user_locks.session_id%type := v('SESSION');
begin 
 
    -- 2024-08-09 GK, HLP-9685
    begin
        select
            count(1)
        into cnt
        from
            gom_process_master_user_locks
        where
                master_id = p_master_id
            and revision = l_revision
            and user_login_id = l_current_user
            and session_id != nvl(l_current_session, session_id)
            and release_timestamp is null; -- This is not required, but added as safety measure (i.e. ensuring that a broken log entry in the lock table defaults the record to be locked)
        if cnt > 0 then 
                ------------------------------ 
            explanation := explanation || '<tr><td>User lock:<td><span aria-hidden="true" class="fa fa-lock fa-2x fam-minus fam-is-danger"></td><td>The record is currently locked by another session on the same user</td></tr>'
            ; 
                ------------------------------ 
        else
                ------------------------------ 
            explanation := explanation || '<tr><td>User lock:<td><span aria-hidden="true" class="fa fa-unlock fa-2x fam-check fam-is-success"></td><td>The record is not currently locked by other sessions on the same user</td></tr>'
            ; 
                ------------------------------ 
        end if;

    end;

    begin
        select
            count(1)
        into cnt
        from
            gom_process_master_user_locks
        where
                master_id = p_master_id
            and revision = l_revision
            and nvl(user_login_id, l_current_user) != l_current_user
            and release_timestamp is null; -- This is not required, but added as safety measure (i.e. ensuring that a broken log entry in the lock table defaults the record to be locked)
        if cnt > 0 then 
                ------------------------------ 
            explanation := explanation || '<tr><td>User lock:<td><span aria-hidden="true" class="fa fa-lock fa-2x fam-minus fam-is-danger"></td><td>The record is currently locked by another user</td></tr>'
            ; 
                ------------------------------ 
        else
                ------------------------------ 
            explanation := explanation || '<tr><td>User lock:<td><span aria-hidden="true" class="fa fa-unlock fa-2x fam-check fam-is-success"></td><td>The record is not currently locked by other users</td></tr>'
            ; 
                ------------------------------ 
        end if;

    end;

    begin
        select
            count(1)
        into cnt
        from
            gom_process_master
        where
                master_id = p_master_id
            and revision = l_revision
            and nvl(master_deactivated, 0) = 1;

        if cnt > 0 then 
                ------------------------------ 
            explanation := explanation || '<tr><td>Record status:<td><span aria-hidden="true" class="fa fa-lock fa-2x fam-minus fam-is-danger"></td><td>The record is currently nullified / soft-deleted</td></tr>'
            ; 
                ------------------------------ 
        else
                ------------------------------ 
            explanation := explanation || '<tr><td>Record status:<td><span aria-hidden="true" class="fa fa-unlock fa-2x fam-check fam-is-success"></td><td>The record is not nullified / soft-deleted</td></tr>'
            ; 
                ------------------------------ 
        end if;

    end;

    begin
        select
            count(1)
        into cnt
        from
            gom_process_master
        where
                master_id = p_master_id
            and revision = l_revision
            and nvl(master_factorylocked, 0) = 1;

        if cnt > 0 then 
                ------------------------------ 
            explanation := explanation || '<tr><td>Record status:<td><span aria-hidden="true" class="fa fa-lock fa-2x fam-minus fam-is-danger"></td><td>The record is currently factory locked</td></tr>'
            ; 
                ------------------------------ 
        else
                ------------------------------ 
            explanation := explanation || '<tr><td>Record status:<td><span aria-hidden="true" class="fa fa-unlock fa-2x fam-check fam-is-success"></td><td>The record is not factory locked</td></tr>'
            ; 
                ------------------------------ 
        end if;

    end;
    
    -- Workflow is complete
    if l_current_task_instance_id is null then
        begin
            select
                wf_lock_proc_rec_on_complete
            into cnt
            from
                gom_wf
            where
                ( 1, wf_id ) in (
                    select
                        wf_task_instance_wfcomplete, wf_id
                    from
                        (
                            select
                                *
                            from
                                gom_wf_task_instance
                            where
                                wf_task_processrecordid = p_master_id
                            order by
                                wf_task_instance_createtime desc
                        )
                    where
                        rownum = 1 -- get latest workflow task for this record 
                );

        exception
            when no_data_found then
                null;
        end;
    
        -- Check if workflow is completed with Lock on Completion enabled: OK - not locked
        if nvl(cnt, 0) = 1 then  
                ------------------------------ 
            explanation := explanation || '<tr><td>Completed worfklow configuration:<td><span aria-hidden="true" class="fa fa-lock fa-2x fam-minus fam-is-danger"></td><td>Workflow is completed and configured to lock on completion</td></tr>'
            ; 
                ------------------------------ 
        else 
                ------------------------------ 
            explanation := explanation || '<tr><td>Completed worfklow configuration:<td><span aria-hidden="true" class="fa fa-unlock fa-2x fam-check fam-is-success"></td><td>Workflow is completed but not configured to lock on completion</td></tr>'
            ; 
                ------------------------------ 
        end if;
    
    -- Workflow is ongoing
    else
        begin 
                -- Get the configuration of the current task step (should records be locked for this step?)  
            select
                nvl(wf_task_lock_proc_rec, 0)
            into cnt
            from
                     gom_wf_tasks gt
                join gom_wf_task_instance gi on gi.wf_task_instance_taskid = gt.wf_task_id
                                                and gi.wf_task_instance_id = l_current_task_instance_id;

        exception
            when no_data_found then
                null; -- Error scenario! in workflow but no task found! 
        end;

        if nvl(cnt, 0) = 1 then  
            ------------------------------ 
            explanation := explanation || '<tr><td>Current step config:<td><span aria-hidden="true" class="fa fa-lock fa-2x fam-minus fam-is-danger"></td><td>The current step is configured to lock the record</td></tr>'
            ; 
            ------------------------------ 
        else 
            ------------------------------ 
            explanation := explanation || '<tr><td>Current step config:<td><span aria-hidden="true" class="fa fa-unlock fa-2x fam-check fam-is-success"></td><td>The current step is not configured to lock the record</td></tr>'
            ; 
            ------------------------------ 
        end if;
            
        -- Get the user permissions on the current workflow task instance 
        l_user_task_access := gom_user_task_instance_access(l_current_task_instance_id, l_current_user);
        if l_user_task_access = 2 then
            ------------------------------ 
            explanation := explanation || '<tr><td>User role:<td><span aria-hidden="true" class="fa fa-unlock fa-2x fam-minus fam-is-success"></td><td>You have write access to the role required to work on this step</td></tr>'
            ; 
            ------------------------------ 
        elsif l_user_task_access = 1 then
            ------------------------------ 
            explanation := explanation || '<tr><td>User role:<td><span aria-hidden="true" class="fa fa-lock fa-2x fam-minus fam-is-warning"></td><td>You have read access to the role required to work on this step</td></tr>'
            ; 
            ------------------------------ 
        else
            ------------------------------ 
            explanation := explanation || '<tr><td>User role:<td><span aria-hidden="true" class="fa fa-lock fa-2x fam-minus fam-is-danger"></td><td>You do not have access to the role required to work on this step</td></tr>'
            ; 
            ------------------------------ 
        end if;

    end if;

    return '<table class="a-IRR-table">'
           || explanation
           || '</table>';
end;
/

