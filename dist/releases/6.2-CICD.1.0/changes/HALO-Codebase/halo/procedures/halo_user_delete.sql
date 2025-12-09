-- liquibase formatted sql
-- changeset HALO:1764246559356 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\halo_user_delete.sql
-- sqlcl_snapshot src/database/halo/procedures/halo_user_delete.sql:null:1b8913565b168c8e4f3fbc9ba1e86bd06b2f3ac8:create

create or replace procedure halo.halo_user_delete (
    user_name varchar2
) is
------------------------------------------------
-- Purpose:            Deletes a user in the APEX framework
-- Input/Output:       user_name: name of user to delete
-- Version:            2.0
-- Changes:            1.0, 2019-06-10, Created (PSP)
--                     2.0, 2019-06-23 (PSP) Security context call updated to use System configuration key value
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
        gom_write_log('HALO_USER_DELETE: Non-admin tried to delete an Admin user - process cancelled .. User: ' ||(v('APP_USER')));
        raise_application_error(-20001, 'You are not allowed to modify a user with Global Admin privileges - please contact your system admin. for assistance.'
        );
        return;
    else
        apex_util.remove_user(p_user_name => user_name);
    end if;

end;
/

