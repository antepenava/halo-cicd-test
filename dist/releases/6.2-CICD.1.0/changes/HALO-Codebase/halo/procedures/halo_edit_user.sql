-- liquibase formatted sql
-- changeset HALO:1764246559053 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\halo_edit_user.sql
-- sqlcl_snapshot src/database/halo/procedures/halo_edit_user.sql:null:2864a77bb454b57dd84da325d00f98200aa5d9ed:create

create or replace procedure halo.halo_edit_user (
    user_name      varchar2,
    account_locked varchar2 -- 'N'/'Y'
) is
------------------------------------------------
-- Purpose:            Update user password and/or user lock status
-- Input/Output:       user_name: name of user, account_locked: Y/N
--                     
-- Version:            1.0, 
-- Changes:            1.0 2019-08-10, Created (PSP)
--                     2.0, 2023-08-09 (PSP) Updated to block updates to Global admin users - if done by a non-Global Admin user (HLP-5501) 
------------------------------------------------ 
    l_userisadmin number := 0;
begin
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    gom_set_session_tz();

    -- Stop non-admin users from creating an admin user front-end
    select
        count(1)
    into l_userisadmin
    from
             gom_users u
        join gom_users_in_groups g on g.users_in_groups_user_id = u.user_login_id
        join gom_usergroups      gg on gg.usergroup_id = g.users_in_groups_usergroup_id
    where
            upper(u.user_login_id) = upper(user_name)
        and gg.usergroup_name = 'Global Admin'
        and nvl(g.users_in_groups_readonly, 0) = 0;

    if
        ( upper(user_name) = 'ADMIN'
        or l_userisadmin > 0 )
        and gom_user_is_admin = 0
    then
        gom_write_log('HALO_EDIT_USER: Non-admin tried to edit an Admin user - process cancelled .. User: ' ||(v('APP_USER')));
        raise_application_error(-20001, 'You are not allowed to modify a user with Global Admin privileges - please contact your system admin. for assistance.'
        );
        return;
    else
        if account_locked = 'N' then
            apex_util.unlock_account(p_user_name => user_name);
            gom_write_log('unlocked account for ' || user_name);
        else
            apex_util.lock_account(p_user_name => user_name);
            gom_write_log('locked account for ' || user_name);
        end if;
    end if;

end;
/

