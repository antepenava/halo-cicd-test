-- liquibase formatted sql
-- changeset HALO:1764246100852 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_user_task_access.sql
-- sqlcl_snapshot src/database/halo/functions/gom_user_task_access.sql:null:a2664ca4cd63a0fa638cb819210b544e98918f4b:create

create or replace function halo.gom_user_task_access (
    task_id      in varchar2,
    user_id      in varchar2,
    territory_id in number default null,
    master_id    in number default null
) return number is 
------------------------------------------------ 
-- Purpose:            Check the current users access on a specific task 
-- Input/Output:       task_id: Id of the task where users access should be checked 
--                     user_id: ID for the user 
--                     Territory ID  
-- Version:            1.0,  
-- Changes:            1.0, Created (PSP) 2018-02-03 
--                     2.0, 2019-12-30 PSP, Updated to include the task ID in the check (previously the function checked across all tasks assigned to the user) 
--                     3.0, 2024-07-23 GK, HLP-9317 - Added look to readonly_ind column inside the GOM_USER_OTHER_ORGANIZATIONS table, as well as adding master_id IN NUMBER default null input parameter to be able to connect GOM_USER_OTHER_ORGANIZATIONS table
--                     4.0, 2025-03-28 (JD): HLP-12875, Users assigned to WF Owner role will at least get readonly access
------------------------------------------------ 
    access_type  number; -- 0: No access, 1: Read-access, 2: Write Access 
    readonly_ind number;
    v_user_id    varchar2(100) := user_id;
begin
    begin
        select
            max(nvl(uoo.readonly_ind, 0))
        into readonly_ind
        from
                 gom_user_other_organizations uoo
            join gom_process_master gpm on gpm.master_orgentity_id = uoo.orgentity_id
            join gom_users          u on uoo.user_id = u.user_id
        where
                u.user_login_id = v_user_id --HLP-10335
            and gpm.master_id = master_id;

    exception
        when others then
            readonly_ind := 0;
    end;

    select
        max(accesstype)
    into access_type
    from
        (
            select
                0 accesstype
            from
                dual -- Default access (no access) - only used if no other access-giving roles are available for the current task instance  
            union all -- Global admin write access 

            select
                decode(gu.usergroup_name,
                       null,
                       0, -- no access 
                       decode(
                    nvl(gg.users_in_groups_readonly, 0),
                    0,
                    case readonly_ind
                            when 1 then
                                1
                            else
                                2 -- write access 
                    end,
                    1,
                    1, -- read access 
                    0 -- default to no access 
                )) accesstype
            from
                     gom_users_in_groups gg
                join gom_usergroups gu on gu.usergroup_id = gg.users_in_groups_usergroup_id
            where
                    upper(gu.usergroup_name) = 'GLOBAL ADMIN'
                and gg.users_in_groups_user_id = user_id 
        ----------------------------------------------------- 
        -- Workflow owner gets readonly access (HLP-12875)
        ----------------------------------------------------- 
            union all
            select
                1 accesstype
            from
                     gom_wf gw
                join gom_users_in_groups gg on gg.users_in_groups_usergroup_id = gw.wf_owner_id
                                               and gg.users_in_groups_user_id = user_id
            where
                gw.wf_id in (
                    select
                        wf_id
                    from
                        gom_wf_tasks
                    where
                        wf_task_id = task_id
                )
            union all -- Write access (requires availaibility of non-read only subscription of relevant role and country / blank country) 

            select
                decode(gg.users_in_groups_user_id,
                       null,
                       0,  -- no access (no matching groups) 
                       decode(
                    nvl(gg.users_in_groups_readonly, 0),
                    0,
                    case readonly_ind
                            when 1 then
                                1
                            else
                                2 -- write access 
                    end,
                    1,
                    1, -- read access 
                    0 -- default to no access 
                )) accesstype
            from
                     gom_wf_tasks gt
                join gom_users_in_groups gg on gg.users_in_groups_usergroup_id = gt.wf_task_assignment_1
                                               and gg.users_in_groups_user_id = user_id
                                               and gt.wf_task_id = task_id 

          -- Territory check  
                                               and ( gom_group_territory_access(gg.users_in_groups_usergroup_id, territory_id, user_id
                                               ) = 1
                                                     or territory_id is null )
        );

    return access_type;
end;
/

