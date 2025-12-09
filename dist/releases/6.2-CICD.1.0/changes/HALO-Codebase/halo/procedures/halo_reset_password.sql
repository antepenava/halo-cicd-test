-- liquibase formatted sql
-- changeset HALO:1764246559270 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\halo_reset_password.sql
-- sqlcl_snapshot src/database/halo/procedures/halo_reset_password.sql:null:e57c5e5ad48b46b33fded374d9191d13809fe68c:create

create or replace procedure halo.halo_reset_password (
    user_name    varchar2,
    new_password varchar2
) is
------------------------------------------------
-- Purpose:            Resets the user password by calling the APEX user framework
-- Input/Output:       new_password: New user password, user_name: name of user
-- Version:            1.0, 2019-06-10
-- Changes:            1.0, Created (PSP)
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
        gom_write_log('HALO_RESET_PASSWORD: Non-admin tried to reset an Admin user - process cancelled .. User: ' ||(v('APP_USER')));
        raise_application_error(-20001, 'You are not allowed to modify a user with Global Admin privileges - please contact your system admin. for assistance.'
        );
        return;
    else
        apex_util.reset_password(
            p_user_name                    => user_name,
            p_new_password                 => new_password,
            p_change_password_on_first_use => true
        );
    end if;

end;
/

