-- liquibase formatted sql
-- changeset HALO:1764246100980 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_user_task_instance_access.sql
-- sqlcl_snapshot src/database/halo/functions/gom_user_task_instance_access.sql:null:d76b0913715c1e54ba41d08e82ec0a4c1f0b7c10:create

create or replace function halo.gom_user_task_instance_access (
    p_task_instance_id in number,
    p_user_id          in varchar2,
    p_master_id        in number default null
) return number is 
------------------------------------------------ 
-- Purpose:            Check the current users access on a specific task instance 
-- Input/Output:       p_task_instance_id: Id of the task instance where users access should be checked 
--                     p_user_id: ID for the user 
-- Version:            2.0  
-- Changes:            1.0 2018-02-03, Created (PSP) 
--                     2.0 2019-08-09 (PSP): Added invividual assignment filter 
--                     3.0 2020-11-08 (PSP): Updated to return 0 (no access) if user do not have the assign role of the current task step of the record (before, the user would get read access if having at least one role in the workflow)
--                     4.0, 2023-04-2023 (PSP): Updated to check if the user has any role in the workflow when checking access to completed records. This utilize the p_master_id attribute. 
--                     5.0, 2024-03-11 (JD): HLP-7093, New table GOM_PROCESS_MASTER_X_ASSIGNEE for multi-user assignment
--                     6.0, 2024-07-24 (GK): HLP-9317, Added look to readonly_ind column inside the GOM_USER_OTHER_ORGANIZATIONS table. This also utilizes the p_master_id attribute.
--                     7.0, 2025-03-28 (JD): HLP-12875, Users assigned to WF Owner role will at least get readonly access
------------------------------------------------ 
    access_type  number; -- 0: No access, 1: Read-access, 2: Write Access 
    readonly_ind number := 0;
begin
    begin
        select
            max(nvl(uoo.readonly_ind, 0))
        into readonly_ind
        from
                 gom_user_other_organizations uoo
            join gom_users          gus on gus.user_id = uoo.user_id
            join gom_process_master gpm on gpm.master_orgentity_id = uoo.orgentity_id
        where
                gus.user_login_id = p_user_id
            and gpm.master_id = p_master_id;

    exception
        when others then
            readonly_ind := 0;
    end;

    select
        max(accesstype)
    into access_type
    from
        ( 
        ----------------------------------------------------- 
        -- Default access is 0 
        ----------------------------------------------------- 
            select
                0 accesstype
            from
                dual -- Default access (no access) - only used if no other access-giving roles are available for the current task instance  
        ----------------------------------------------------- 
        -- Global admin access 
        ----------------------------------------------------- 
            union all
            select
                decode(readonly_ind, 1, 1, 2) accesstype
            from
                     gom_users_in_groups gg
                join gom_usergroups gu on gu.usergroup_id = gg.users_in_groups_usergroup_id
            where
                upper(gu.usergroup_name) in ( 'GLOBAL ADMIN' )
                and nvl(gg.users_in_groups_readonly, 0) = 0
                and gg.users_in_groups_user_id = p_user_id
            union all
            select
                1 accesstype
            from
                     gom_users_in_groups gg
                join gom_usergroups gu on gu.usergroup_id = gg.users_in_groups_usergroup_id
            where
                upper(gu.usergroup_name) in ( 'GLOBAL ADMIN' )
                and nvl(gg.users_in_groups_readonly, 0) = 1
                and gg.users_in_groups_user_id = p_user_id 
        ----------------------------------------------------- 
        -- Workflow owner gets readonly access (HLP-12875)
        ----------------------------------------------------- 
            union all
            select
                1 accesstype
            from
                     gom_wf gw
                join gom_users_in_groups gg on gg.users_in_groups_usergroup_id = gw.wf_owner_id
                                               and gg.users_in_groups_user_id = p_user_id
                join gom_process_master  gm on gm.current_revision = 1
                                              and gm.master_id = nvl(p_master_id,(
                    select
                        wf_task_processrecordid
                    from
                        gom_wf_task_instance
                    where
                        wf_task_instance_id = p_task_instance_id
                ))
            where
                gw.wf_id = gm.master_wf_id
		----------------------------------------------------- 
        -- Write access (requires availability of non-read only subscription of relevant role and country / blank country) - and record must not be assigned to another user 
        -- Read access (requires availability of read only subscription of relevant role and country / blank country.) 
        ----------------------------------------------------- 
            union all
            select
                decode(gg.users_in_groups_readonly,
                       1,
                       1, -- Readonly is ticked on the role > Read access 
                       decode(
                    nvl(gxa.gxa_master_user_id, gm.master_user_id), -- Check individual assignment filters 
                    null,
                    decode(readonly_ind, 1, 1, 2), -- No individual assignment > Write 
                    p_user_id,
                    decode(readonly_ind, 1, 1, 2), -- User is the individual assigned user > Write access 
                    1
                ) -- User is not the individually assigned user > Read access (overall where clause takes care of task switch to hide if user is not assigned user) 
                ) accesstype
            from
                     gom_wf_tasks gt
                join gom_users_in_groups           gg -- Get information on users specific assigned roles 
                 on gg.users_in_groups_usergroup_id = gt.wf_task_assignment_1
                                               and gg.users_in_groups_user_id = p_user_id
                join gom_process_master            gm on gm.current_revision = 1
                                              and gm.master_id = nvl(p_master_id,(
                    select
                        wf_task_processrecordid
                    from
                        gom_wf_task_instance
                    where
                        wf_task_instance_id = p_task_instance_id
                ))
                left join gom_process_master_x_assignee gxa on gm.master_id = gxa.gxa_master_id
                                                               and gm.revision = gxa.gxa_revision
            where  
            -- Current task is within the role responsibiltiy of the user
                ( ( p_task_instance_id is not null
                    and gt.wf_task_id = (
                    select
                        wf_task_instance_taskid
                    from
                        gom_wf_task_instance
                    where
                        wf_task_instance_id = p_task_instance_id
                ) )
                  or -- Record is not in workflow and user has a role in at least one task in the workflow
                   ( p_task_instance_id is null
                       and gt.wf_id = (
                    select
                        master_wf_id
                    from
                        gom_process_master
                    where
                            master_id = p_master_id
                        and current_revision = 1
                ) ) )
                and not ( nvl(
                        nvl(gxa.gxa_master_user_id, gm.master_user_id),
                        p_user_id
                    ) <> p_user_id
                          and gt.wf_task_hide_on_individ_assign = 1 ) -- Exclude records assigned to another user which is different from current user and where the workflow is configured to hide records when individually assigned 
        );

    return access_type;
end;
/

