-- liquibase formatted sql
-- changeset HALO:1764324684129 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\gom_case_assignment.sql
-- sqlcl_snapshot src/database/halo/package_bodies/gom_case_assignment.sql:null:0bfbcb112fbc615e85dbec861ac62aa94a5997a8:create

create or replace package body halo.gom_case_assignment as
/******************************************************************************
   NAME:       GOM_CASE_ASSIGNMENT
   PURPOSE:    This package provides the objects required to handle auto-assignment of cases
   AUTHOR:     Peter Stroyer Pallesen
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2022/01/08  PSP        1. Created
   1.1        2022/02/03  PSP        2. Added lock release after assignment
   1.2        2022/03/31  PSP        3. Updated assignment to include assignment of unassigned correspondence records to the same user as the master record
   1.3        2022/11/01  JD         4. Introduced new CAP on user level (hlp-2306)
   1.4        2022/11/26  PSP        5. HLP-2957: Updated case auto assign to only assign active (in workflow) cases
   1.5        2023/08/04  VK         6. HLP-3935: Added commit to assigning loop and added additional logging. If no users are found loop ends.
   ******************************************************************************/
    --------------------------------------------
    function get_user_allocation_setting (
        p_user_login_id varchar2
    ) return number is
        l_allow_assignment number;
    begin
        select
            user_allowassign
        into l_allow_assignment
        from
            gom_users
        where
            lower(user_login_id) = lower(p_user_login_id);

        return l_allow_assignment;
    exception
        when others then
            return null;
    end;

    function get_user_completed_case_count (
        p_user_login_id varchar2,
        p_days          in number default 1
    ) return number is
        l_count number;
    begin
        select
            count(gom_wf_task_instance.wf_id)
        into l_count
        from
            gom_wf_task_instance
        where
                lower(wf_task_instance_login_user_id) = lower(p_user_login_id)
            and wf_task_instance_completedtime >= current_date - p_days;

        return l_count;
    exception
        when others then
            return null;
    end;
    --------------------------------------------
    function get_user_assigned_cases (
        p_user_login_id varchar2
    ) return number is
        l_assignment number;
    begin
        select
            count(1)
        into l_assignment
        from
            gom_wf_task_instance gi,
            gom_wf_tasks         gt,
            gom_wf,
            gom_process_master   gm
        where
                nvl(gm.master_deactivated, 0) = 0
            and gm.current_revision = 1
            and gm.master_id = gi.wf_task_processrecordid
                -- Access check
            and gm.master_user_id = p_user_login_id
            and gt.wf_task_id = gi.wf_task_instance_taskid
            and gom_wf.wf_id = gi.wf_id
            and gi.wf_task_instance_completed != 1;

        return l_assignment;
    exception
        when others then
            return 0;
    end;
    --------------------------------------------
    function get_user_allocation_setting_gui (
        p_user_login_id varchar2
    ) return varchar2 is

        l_stylebox        varchar(255);
        l_styletext       varchar(255);
        l_user_setting    varchar2(4000);
        l_current_user_id number;
    begin
        select
            user_id
        into l_current_user_id
        from
            gom_users
        where
            user_login_id = v('APP_USER');

        if get_user_allocation_setting(p_user_login_id) = 0 then -- Not allowed
            l_stylebox := 'style="background-color: #fff3f0;"';
            l_styletext := 'style="color: #660000;"';
            l_user_setting := '<div '
                              || l_stylebox
                              || ' class="card">
                                        <div class="card-body">
                                            <div class="row">
                                                <div class="col mt-0">
                                                    <h5 class="card-title"><a href="'
                              || apex_util.prepare_url(
                p_url           => 'f?p='
                         || v('APP_ID')
                         || ':47:'
                         || v('SESSION')
                         || ':::47:P47_USER_ID:'
                         || l_current_user_id,
                p_checksum_type => 'SESSION'
            )
                              || '">Allow assigning of tasks to me </a></h5>
                                                </div>
                                                <div class="col-auto">
                                                    <div class="stat text-primary">
                                                        <i class="align-middle" data-feather="bookmark"></i>
                                                    </div>
                                                </div>
                                            </div>
                                            <span '
                              || l_styletext
                              || ' class="display-4">No</span>
                                        </div>
                                        </div>';

        else -- Allowed
            l_stylebox := 'style="background-color: #f8fff3;"';
            l_styletext := 'style="color: #006600;"';
            l_user_setting := '<div '
                              || l_stylebox
                              || ' class="card">
                                        <div class="card-body">
                                            <div class="row">
                                                <div class="col mt-0">
                                                   <h5 class="card-title"><a href="'
                              || apex_util.prepare_url(
                p_url           => 'f?p='
                         || v('APP_ID')
                         || ':47:'
                         || v('SESSION')
                         || ':::47:P47_USER_ID:'
                         || l_current_user_id,
                p_checksum_type => 'SESSION'
            )
                              || '">Allow assigning of tasks to me </a></h5>
                                                </div>
                                                <div class="col-auto">
                                                    <div class="stat text-primary">
                                                        <i class="align-middle" data-feather="bookmark"></i>
                                                    </div>
                                                </div>
                                            </div>
                                            <span '
                              || l_styletext
                              || ' class="display-4">Yes</span>
                                        </div>
                                        </div>';

        end if;

        return l_user_setting;
    end;
    --------------------------------------------
    function get_curr_user_assigned_tasks_count_gui (
        p_user_login_id varchar2
    ) return varchar2 is

        l_user_setting        varchar2(4000);
        l_assigned_open_tasks number(6);
        l_stylebox            varchar(255);
        l_styletext           varchar(255);
    begin
        l_assigned_open_tasks := get_user_assigned_cases(p_user_login_id);
        l_user_setting := '<div '
                          || l_stylebox
                          || ' class="card">
                                        <div class="card-body">
                                            <div class="row">
                                                <div class="col mt-0">
                                                    <h5 class="card-title"><a href="'
                          || apex_util.prepare_url(
            p_url           => 'f?p='
                     || v('APP_ID')
                     || ':41:'
                     || v('SESSION')
                     || ':::41',
            p_checksum_type => 'SESSION'
        )
                          || '">My open assigned tasks</a></h5>
                                                </div>
                                                <div class="col-auto">
                                                    <div class="stat text-primary">
                                                        <i class="align-middle" data-feather="bookmark"></i>
                                                    </div>
                                                </div>
                                            </div>
                                            <span '
                          || l_styletext
                          || ' class="display-4">'
                          || l_assigned_open_tasks
                          || '</span>
                                        </div>
                                    </div>';

        return l_user_setting;
    end;
    --------------------------------------------
    function get_curr_user_24h_completed_tasks_gui (
        p_user_login_id varchar2
    ) return varchar2 is
        l_stylebox     varchar(255);
        l_styletext    varchar(255);
        l_user_setting varchar2(4000);
    begin
        l_user_setting := '<div '
                          || l_stylebox
                          || ' class="card">
                                    <div class="card-body">
                                        <div class="row">
                                            <div class="col mt-0">
                                                <h5 class="card-title">My handled tasks last 24h</h5>
                                            </div>
                                            <div class="col-auto">
                                                <div class="stat text-primary">
                                                    <i class="align-middle" data-feather="calendar"></i>
                                                </div>
                                            </div>
                                        </div>
                                        <span '
                          || l_styletext
                          || ' class="display-4">'
                          || get_user_completed_case_count(p_user_login_id, 1)
                          || '</span>
                                    
                                    
                                        
                                    </div>
                                </div>';

        return l_user_setting;
    end;
    --------------------------------------------
    function get_curr_user_7d_completed_tasks_gui (
        p_user_login_id varchar2
    ) return varchar2 is
        l_stylebox     varchar(255);
        l_styletext    varchar(255);
        l_user_setting varchar2(4000);
    begin
        l_user_setting := '<div '
                          || l_stylebox
                          || ' class="card">
                                    <div class="card-body">
                                        <div class="row">
                                            <div class="col mt-0">
                                                <h5 class="card-title">My handled tasks last 7 days</h5>
                                            </div>
                                            <div class="col-auto">
                                                <div class="stat text-primary">
                                                    <i class="align-middle" data-feather="calendar"></i>
                                                </div>
                                            </div>
                                        </div>
                                        <span '
                          || l_styletext
                          || ' class="display-4">'
                          || get_user_completed_case_count(p_user_login_id, 7)
                          || '</span>
                                    
                                    
                                        
                                    </div>
                                </div>';

        return l_user_setting;
    end;
    --------------------------------------------
    function get_curr_user_30d_completed_tasks_gui (
        p_user_login_id varchar2
    ) return varchar2 is
        l_stylebox     varchar(255);
        l_styletext    varchar(255);
        l_user_setting varchar2(4000);
    begin
        l_user_setting := '<div '
                          || l_stylebox
                          || ' class="card">
                                    <div class="card-body">
                                        <div class="row">
                                            <div class="col mt-0">
                                                <h5 class="card-title">My handled tasks last 30 days</h5>
                                            </div>
                                            <div class="col-auto">
                                                <div class="stat text-primary">
                                                    <i class="align-middle" data-feather="calendar"></i>
                                                </div>
                                            </div>
                                        </div>
                                        <span '
                          || l_styletext
                          || ' class="display-4">'
                          || get_user_completed_case_count(p_user_login_id, 30)
                          || '</span>
                                    
                                    
                                        
                                    </div>
                                </div>';

        return l_user_setting;
    end;
    --------------------------------------------
    procedure auto_assign_cases (
        p_workflow_id in varchar2 default null,
        p_master_id   in number default null
    ) is
    --------------------------------------------
    -- LOGGING
        k_user_name                constant varchar2(50 char) := 'HALO';
        k_module_name              constant varchar2(50 char) := 'GENERAL';
        k_package_name             constant varchar2(50 char) := 'GOM_CASE_ASSIGNMENT';
        k_ll_debug                 constant number := 1;
        k_ll_info                  constant number := 2;
        k_ll_warn                  constant number := 3;
        k_ll_error                 constant number := 4;
        l_assign_user_login_id     varchar2(255) := null;
        l_wf_task_assign_userid    number; /* GOM_USERS.USER_ID */
        l_wf_task_autoassign       number;
        l_user_case_assignment_cap number := nvl(
            gom_get_common_profile_value('Auto-assignment', 'User case limit'),
            50
        );
        
    -- Cases in scope of auto-assignment
        cursor l_cases is
        select
            m.master_id,
            t.wf_task_assign_userid,
            t.wf_task_assign_userlevel,
            t.wf_task_autoassign,
            t.wf_task_assignment_1
        from
                 gom_process_master m
            join gom_wf_task_instance i
            join gom_wf_tasks t on t.wf_task_id = i.wf_task_instance_taskid on i.wf_task_processrecordid = m.master_id
                                                                               and i.process_record_revision = m.revision
                                                                               and nvl(i.wf_task_instance_completed, 0) = 0
        where
            ( p_master_id = m.master_id
              or p_master_id is null )
            and nvl(m.master_deactivated, 0) = 0
            and m.current_revision = 1
            and nvl(t.wf_task_autoassign, 0) > 0 -- Only pick cases where workflow is configured to auto-assign
            and ( m.master_wf_id = p_workflow_id
                  or p_workflow_id is null ) -- Only process cases within the current workflow
            and ( m.master_user_id is null
                  or t.wf_task_assign_override = 1 ) -- Case is not assigned - OR workflow task is configured to override existing assignment
            and m.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

    begin
        for cas in l_cases loop
            if
                cas.wf_task_assign_userid is not null
                and cas.wf_task_autoassign = 4
            then
                -- Assign to specific user
                begin
                    select
                        user_login_id
                    into l_assign_user_login_id
                    from
                        gom_users
                    where
                            user_id = cas.wf_task_assign_userid
                        and get_user_assigned_cases(user_login_id) < (
                            select
                                nvl(user_max_assign, l_user_case_assignment_cap)
                            from
                                dual
                        );

                exception
                    when others then
                        continue;
                end;
            elsif cas.wf_task_autoassign = 1 then
                -- Random member matching criteria
                begin
                    select
                        user_login_id
                    into l_assign_user_login_id
                    from
                        (
                            select
                                user_login_id,
                                dbms_random.value
                            from
                                gom_users
                            where
                                    user_allowassign = 1 -- User accepts assignments
                                and nvl(user_locked, 0) = 0
                                and nvl(deleted, 0) = 0
                                and get_user_assigned_cases(user_login_id) < (
                                    select
                                        nvl(user_max_assign, l_user_case_assignment_cap)
                                    from
                                        dual
                                )
                                and gom_master_access(cas.master_id, user_login_id) = 1 -- User has access to record
                                and exists -- User has write access to the task
                                 (
                                    select
                                        1
                                    from
                                        gom_users_in_groups g
                                    where
                                            g.users_in_groups_user_id = user_login_id
                                        and g.users_in_groups_usergroup_id = cas.wf_task_assignment_1 -- Assignment group
                                        and nvl(g.users_in_groups_readonly, 0) = 0 -- Write access
                                )
                                and ( nvl(user_level, 0) = cas.wf_task_assign_userlevel
                                      or cas.wf_task_assign_userlevel is null ) -- User experience level check
                            order by
                                2
                        )
                    where
                        rownum = 1; -- Random user (ordered by random number)
                exception
                    when others then
                        continue; -- No applicable users found
                end;
            elsif cas.wf_task_autoassign = 2 then
                -- Yes, to least assigned member past 24h
                begin
                    select
                        user_login_id
                    into l_assign_user_login_id
                    from
                        (
                            select
                                user_login_id,
                                (
                                    select
                                        count(1)
                                    from
                                        gom_process_master m
                                    where
                                            nvl(m.master_deactivated, 0) = 0
                                        and m.master_user_id = user_login_id -- Assigned to user
                                        and m.current_revision = 1
                                        and m.master_createtime > current_date - 1 -- Created within last 24 hours
                                ) assigned_case_ct
                            from
                                gom_users
                            where
                                    nvl(user_locked, 0) = 0
                                and nvl(deleted, 0) = 0
                                and user_allowassign = 1 -- User accepts assignments
                                and gom_master_access(cas.master_id, user_login_id) = 1 -- User has access to record
                                and get_user_assigned_cases(user_login_id) < (
                                    select
                                        nvl(user_max_assign, l_user_case_assignment_cap)
                                    from
                                        dual
                                )
                                and exists -- User has write access to the task
                                 (
                                    select
                                        1
                                    from
                                        gom_users_in_groups g
                                    where
                                            g.users_in_groups_user_id = user_login_id
                                        and g.users_in_groups_usergroup_id = cas.wf_task_assignment_1 -- Assignment group
                                        and nvl(g.users_in_groups_readonly, 0) = 0 -- Write access
                                )
                                and ( nvl(user_level, 0) = cas.wf_task_assign_userlevel
                                      or cas.wf_task_assign_userlevel is null ) -- User experience level check
                            order by
                                2 asc -- Assigned case count 
                        )
                    where
                        rownum = 1; -- Sorted by lowest assignments
                exception
                    when others then
                        continue; -- No applicable users found
                end;
            elsif cas.wf_task_autoassign = 3 then
                -- Yes, to currently least assigned member
                begin
                    select
                        user_login_id
                    into l_assign_user_login_id
                    from
                        (
                            select
                                user_login_id,
                                get_user_assigned_cases(user_login_id)
                            from
                                gom_users
                            where
                                    user_allowassign = 1 -- User accepts assignments
                                and nvl(user_locked, 0) = 0
                                and nvl(deleted, 0) = 0
                                and gom_master_access(cas.master_id, user_login_id) = 1 -- User has access to record
                                and get_user_assigned_cases(user_login_id) < (
                                    select
                                        nvl(user_max_assign, l_user_case_assignment_cap)
                                    from
                                        dual
                                )
                                and exists -- User has write access to the task
                                 (
                                    select
                                        1
                                    from
                                        gom_users_in_groups g
                                    where
                                            g.users_in_groups_user_id = user_login_id
                                        and g.users_in_groups_usergroup_id = cas.wf_task_assignment_1 -- Assignment group
                                        and nvl(g.users_in_groups_readonly, 0) = 0 -- Write access
                                )
                                and ( nvl(user_level, 0) = cas.wf_task_assign_userlevel
                                      or cas.wf_task_assign_userlevel is null ) -- User experience level check
                            order by
                                2 asc
                        )
                    where
                        rownum = 1; -- Sorted by current assignments ascending
                exception
                    when others then
                        continue; -- No applicable users found
                end;
            else
                l_assign_user_login_id := null;
            end if;
            -------------------
            -- ASSIGN!
            -------------------
            if l_assign_user_login_id is not null then
                halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, 'ASSIGN_CASES', 1,
                                         'Assigning case '
                                         || cas.master_id
                                         || ' to user '
                                         || l_assign_user_login_id);

                update gom_process_master
                set
                    master_user_id = l_assign_user_login_id
                where
                    (
                    -- The record itself    
                     ( master_id = cas.master_id )
                    -- Assign correspondence on the record (which is not already assigned) to the same user
                      or ( master_parent_id = cas.master_id
                           and master_user_id is null
                           and master_wf_id in (
                        select
                            wf_id
                        from
                            gom_wf
                        where
                            wf_type = 2
                    ) ) )
                    and current_revision = 1;

                commit;
                -- Remove locks from other users
                if nvl(
                    gom_process_user_lock_state(cas.master_id),
                    l_assign_user_login_id
                ) != l_assign_user_login_id then
                    gom_user_lock_release(
                        p_master_id     => cas.master_id,
                        p_user_login_id => gom_process_user_lock_state(cas.master_id)
                    );
                end if;

            end if;

            l_assign_user_login_id := null;
        end loop;
            -- Get workflow configuration 
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, 'ASSIGN_CASES', 1,
                                 'Case assignment done');
    end;

end;
/

