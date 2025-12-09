-- liquibase formatted sql
-- changeset HALO:1764246097776 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_process_lock_state.sql
-- sqlcl_snapshot src/database/halo/functions/gom_process_lock_state.sql:null:48dae225db10bb80b67bbf93d5527eae89c7f529:create

create or replace function halo.gom_process_lock_state (
    process_record_id       in number,
    process_record_revision number,
    lock_if_workflow_active in number default null,
    process_id              in number default null,
    territory_id            in number default null,
    p_ignorefactorylock     number default 0,
    p_userisadmin           number default gom_user_is_admin()
) return number is 
------------------------------------------------ 
-- Purpose:            This function checks the lock state of a process record (returns 1 if locked / readonly, returns 0 if un-locked / write) 
--                     1. Check if process record is in Complete status -> lock if true 
--                     a. If record is in active workflow then check: 
--                            a.1 Is the active step configured to lock the process record (checked against workflow configuration) -> Lock if true 
--                     b. If record is not in active workflow then check: 
--                            b.1 Check if   
--                            b.1 Check if user has write access to the record (using GOM_MASTER_ACCESS) -> Lock if false 
--                     c. If record is in active workflow then check general task write access  
--                        (using GOM_USER_TASK_INSTANCE_ACCESS) --> Lock if no write access 
-- Input/Output:        
--                     process_record_id: Master process record to be checked 
--                     lock_if_workflow_active: Not used 
--                     process_id: Master process record to be checked 
--                     process_record_revision: Master process record revision to be checked 
--                     process_id: Not used 
--                     territory_id: Not used 
--                     ignoreFactoryLock: If set to 1, the page will not lock even if the factory lock flag is set on the record, if set to 0, the page will lock unless p_userIsAdmin is set to 1.
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
--                     2.0, 12-09-2021 PSP, Updated to lock if a record is Deactivated (JIRA HAL-77)
--                     3.0, 11-Jul-2022 JD, Updated to lock if a record is created by data loader and wf configuration is set to lock on completion
--                     3.1, 2022-11-02 (PSP) Added p_ignoreFactoryLock NUMBER default 0, p_userIsAdmin NUMBER default 0, https://insife.atlassian.net/browse/HLP-2601 
--                     4.0, 2024-07-01 JD, HLP-9481 - records should be locked if wf is completed and user is not assigned to the WF_TASK_CREATE_ROLE
--                     4.1, 2024-07-30 GK, HLP-9317 - records should be locked if user has read-only flag set on the organisation level, by passing the master_id parameter when calling the GOM_USER_TASK_INSTANCE_ACCESS function
--                     4.1, 2024-07-30 GK, HLP-9685 - added checking session_id inside the GOM_PROCESS_MASTER_USER_LOCKS table
------------------------------------------------  
    l_lock_status             number;
    l_current_instance        number;
    l_user_task_access        number;
    l_completion_lock         number;
    l_factory_lock            number;
    l_current_user            gom_users.user_login_id%type := upper(v('APP_USER'));
    l_user_lock               number;
    l_deactivation_lock       number;
    l_user_has_wf_create_role number;
    l_current_session         gom_process_master_user_locks.session_id%type := v('SESSION');
begin   
   -- Check if the record is locked by another user
    begin
        select
            count(1)
        into l_user_lock
        from
            gom_process_master_user_locks
        where
                master_id = process_record_id
            and revision = process_record_revision
            and ( nvl(user_login_id, l_current_user) != l_current_user
                  or ( nvl(user_login_id, l_current_user) = l_current_user
                       and session_id != nvl(l_current_session, 0) ) )
            and release_timestamp is null; -- This is not required, but added as safety measure (i.e. ensuring that a broken log entry in the lock table defaults the record to be locked)
        if l_user_lock > 0 then
            return 1; -- Locked by other user
        end if;
    end;
    -- Check if the record is deactivated
    begin
        select
            count(1)
        into l_deactivation_lock
        from
            gom_process_master
        where
                master_id = process_record_id
            and revision = process_record_revision
            and nvl(master_deactivated, 0) = 1;

        if l_deactivation_lock > 0 then
            return 1; -- Locked by de-activation
        end if;
    end;
    -- Check if the record is factory locked
    begin
        select
            count(1)
        into l_factory_lock
        from
            gom_process_master
        where
                master_id = process_record_id
            and revision = process_record_revision
            and master_factorylocked = 1
            and p_ignorefactorylock = 0
            and p_userisadmin = 0; -- If user is Global admin, factory locks are ignored.
        if l_factory_lock > 0 then
            return 1; -- Locked by factory lock (and user is not global admin)
        end if;
    end;
   -- Check if process record version is current version 
    if process_record_revision = gom_current_prec_revision(process_record_id) then
        l_current_instance := null;
        l_lock_status := 0; -- Unlock per default 
        begin 
            -- Check if record has a completed workflow where lock on completion is enabled 
            select
                wf_lock_proc_rec_on_complete
            into l_completion_lock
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
                                wf_task_processrecordid = process_record_id
                            order by
                                wf_task_instance_createtime desc
                        )
                    where
                        rownum = 1 -- get latest workflow task for this record 
                );

        exception
            when no_data_found then
                l_completion_lock := 0;
        end;

        if nvl(l_completion_lock, 0) = 0 then
            begin 
				-- Check if record has no task instances (data load) and lock on completion is enabled in workflow configuration 
                select
                    wf.wf_lock_proc_rec_on_complete
                into l_completion_lock
                from
                    gom_wf             wf,
                    gom_process_master gm
                where
                        wf.wf_id = gm.master_wf_id
                    and revision = process_record_revision
                    and master_id = process_record_id
                    and gom_check_process_wf_status(process_record_id) = 0;

            exception
                when no_data_found then
                    l_completion_lock := 0;
            end;
        end if;

        if nvl(l_completion_lock, 0) = 1 then
            l_lock_status := 1;
        else
            begin
                begin 
                    -- Get current task instance of process record workflow (if any) 
                    select
                        max(wf_task_instance_id)
                    into l_current_instance
                    from
                        gom_wf_task_instance
                    where
                            wf_task_processrecordid = process_record_id
                        and wf_task_instance_completed = 0; 
                -- Record is not in active workflow 
                exception
                    when no_data_found then
                        l_lock_status := 0;
                end; 
                -- Logic for records in active workflow 
                if l_current_instance is not null then
                    begin 
                            -- Get the configuration of the current task step (should records be locked for this step?)  
                        select
                            nvl(wf_task_lock_proc_rec, 0)
                        into l_lock_status
                        from
                                 gom_wf_tasks gt
                            join gom_wf_task_instance gi on gi.wf_task_instance_taskid = gt.wf_task_id
                                                            and gi.wf_task_instance_id = l_current_instance;

                    exception
                        when no_data_found then
                            l_lock_status := 1; -- No linked workflow tasks found --> lock 
                    end;

                end if;

            end;

            if
                l_lock_status = 0
                and l_current_instance is not null
            then -- If record is not locked due to task step configuration (see above) then check other access configurations 
                begin 
                    -- Get the user permissions on the current workflow task instance 
                    l_user_task_access := gom_user_task_instance_access(
                        p_task_instance_id => l_current_instance,
                        p_user_id          => l_current_user,
                        p_master_id        => process_record_id
                    ); 
                    -- Check if user has write access on current workflow task 
                    if nvl(l_user_task_access, 0) < 2 then
                        l_lock_status := 1;
                    end if;
                end;

			/*HLP-9481 - records should be locked if wf is completed and user is not assigned to the WF_TASK_CREATE_ROLE*/
            elsif
                l_lock_status = 0
                and l_current_instance is null
            then
                select
                    count(1)
                into l_user_has_wf_create_role
                from
                    gom_users_in_groups
                where
                        users_in_groups_user_id = v('APP_USER')
                    and users_in_groups_usergroup_id = (
                        select
                            wf_task_create_role
                        from
                            gom_wf             wf,
                            gom_process_master gm
                        where
                                wf.wf_id = gm.master_wf_id
                            and revision = process_record_revision
                            and master_id = process_record_id
                    )
                    and nvl(users_in_groups_readonly, 0) = 0;

                if l_user_has_wf_create_role = 0 then
                    l_lock_status := 1;
                end if;
            end if;

        end if;

    else
        l_lock_status := 1; -- Process record is not latest version (= revision history view) 
    end if;

    return l_lock_status;
exception
    when others then
        raise;
end;
/

