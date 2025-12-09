-- liquibase formatted sql
-- changeset HALO:1764324934687 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_grant_access_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_grant_access_bot.sql:null:9d898043f141a2c09f34a350b824f563f33e92ce:create

create or replace procedure halo.gom_grant_access_bot (
    p_wf_task_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            This automation grants access to users based on details from the Training- and Training setup records. The automation finds the relevant roles from the parent of the Training record (Training Setup) and assigns the configured roles 
-- Input/Output:       p_wf_task_instance_id: ID of the current task (automation step) of the Training record. 
-- Version:            1.0 
-- Changes:            1.0, Created (PSP) 2019-08-06 
--                     2.0, HALO 3.0, 20-04-2021, PSP: Added support for readonly roles 
--                     2.1, PSP, 20-04-2022: Added debug steps. 
--                     3.0, JD, 19-01-2023, bugfix for HLP-2954: handle updates from write to readonly and readonly to write  
------------------------------------------------  
    v_master_id             number; -- Training record 
    v_master_parent_id      number; -- Training setup record 
    v_user_login_id         gom_users.user_login_id%type;
    v_roles_string          gom_training.training_roles%type; -- Roles configured on the Training setup record 
    v_roles_string_readonly gom_training.training_roles_readonly%type; -- Roles configured on the Training setup record (readonly)
    v_roles                 apex_t_varchar2;
    v_role_exists           number;
    v_role_ro_exists        number;
    v_debug                 varchar2(1000 char);
begin
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    begin
        select
            gm.master_id,
            gm.master_parent_id,
            gm.master_user_id
        into
            v_master_id,
            v_master_parent_id,
            v_user_login_id
        from
                 gom_wf_task_instance gi
            join gom_process_master gm on gm.master_id = gi.wf_task_processrecordid
                                          and gm.current_revision = 1
        where
            gi.wf_task_instance_id = p_wf_task_instance_id;

    exception
        when no_data_found then
            null;
            v_debug := 'No core master record data found. '; -- will be handled by if statement below 
    end; 
 
  -- Get configured roles from the Training Setup record 
    begin
        select
            training_roles,
            training_roles_readonly
        into
            v_roles_string,
            v_roles_string_readonly
        from
            gom_training
        where
                training_id = v_master_parent_id
            and current_revision = 1;

        v_debug := v_debug
                   || '. Training roles: '
                   || v_roles_string;
    exception
        when no_data_found then
            null;
            v_debug := v_debug || 'No configured roles found. ';
    end; 
 
  
  -- Readonly access (we start with these as readonly takes precedence over write (if users are configured with both, they will only get read access))
    v_roles := apex_string.split(v_roles_string_readonly, ':');
    if
        v_roles.count > 0
        and v_user_login_id is not null
    then 
    -- loop through roles and assign to user 
        for r in 1..v_roles.count loop 
       -- check if role is already granted - otherwise grant 
            begin
                select
                    count(1)
                into v_role_exists
                from
                    gom_users_in_groups
                where
                        users_in_groups_user_id = v_user_login_id
                    and users_in_groups_usergroup_id = v_roles(r);

                if v_role_exists < 1 then
                    insert into gom_users_in_groups (
                        users_in_groups_user_id,
                        users_in_groups_usergroup_id,
                        users_in_groups_territory,
                        users_in_groups_readonly
                    ) values ( v_user_login_id,
                               v_roles(r),
                               null,
                               1 );

                else
            --check if role is granted as readonly - otherwise set RO flag
                    select
                        count(1)
                    into v_role_ro_exists
                    from
                        gom_users_in_groups
                    where
                            users_in_groups_user_id = v_user_login_id
                        and users_in_groups_usergroup_id = v_roles(r)
                        and users_in_groups_readonly = 1;

                    if v_role_ro_exists < 1 then
                        update gom_users_in_groups
                        set
                            users_in_groups_readonly = 1
                        where
                                users_in_groups_user_id = v_user_login_id
                            and users_in_groups_usergroup_id = v_roles(r);

                    end if;

                end if;

            end;
        end loop;
    end if;  
  
  -- Write access
    v_roles := apex_string.split(v_roles_string, ':');
    if
        v_roles.count > 0
        and v_user_login_id is not null
    then 
    -- loop through roles and assign to user 
        for r in 1..v_roles.count loop 
 
       -- check if role is already granted - otherwise grant 
            begin
                select
                    count(1)
                into v_role_exists
                from
                    gom_users_in_groups
                where
                        users_in_groups_user_id = v_user_login_id
                    and users_in_groups_usergroup_id = v_roles(r);

                if v_role_exists < 1 then
                    insert into gom_users_in_groups (
                        users_in_groups_user_id,
                        users_in_groups_usergroup_id,
                        users_in_groups_territory,
                        users_in_groups_readonly
                    ) values ( v_user_login_id,
                               v_roles(r),
                               null,
                               null );

                else
            --check if role is in v_roles_string_readonly - if yes, do nothing(readonly takes precedence over write) - otherwise, record might need an update
                    select
                        count(1)
                    into v_role_ro_exists
                    from
                        (
                            select
                                column_value role_id
                            from
                                table ( apex_string.split(v_roles_string_readonly, ':') )
                        ) ro_roles
                    where
                        role_id = v_roles(r);

                    if v_role_ro_exists < 1 then
                --check if role is granted as readonly - if yes, update to write
                        select
                            count(1)
                        into v_role_ro_exists
                        from
                            gom_users_in_groups
                        where
                                users_in_groups_user_id = v_user_login_id
                            and users_in_groups_usergroup_id = v_roles(r)
                            and users_in_groups_readonly = 1;

                        if v_role_ro_exists > 0 then
                            update gom_users_in_groups
                            set
                                users_in_groups_readonly = 0
                            where
                                    users_in_groups_user_id = v_user_login_id
                                and users_in_groups_usergroup_id = v_roles(r);

                        end if;

                    end if;

                end if;

            end;
        end loop;
    end if;  
  
    
  -- Call Audit log 
  -- GOM_USERS_IN_GROUPS_AUD_PROC(); 
     
  -- Complete wf step and move to next step in workflow 
    gom_write_log('INFO: GOM_GRANT_ACCESS_BOT - For user '
                  || v_user_login_id
                  || '. ' || v_debug);
    gom_complete_wf_step_bot(p_wf_task_instance_id);
exception
    when others then
        gom_write_log('ERROR: GOM_GRANT_ACCESS_BOT failed to run for record '
                      || v_master_id
                      || '. ' || sqlerrm);
end;
/

