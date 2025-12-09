-- liquibase formatted sql
-- changeset HALO:1764246558891 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\halo_create_user.sql
-- sqlcl_snapshot src/database/halo/procedures/halo_create_user.sql:null:de93a96437527a3d0c0691f8c20412fcef99f949:create

create or replace procedure halo.halo_create_user (
    email_address varchar2,
    web_password  varchar2,
    user_name     varchar2
) is
------------------------------------------------
-- Purpose:            Creates a new user calling the APEX framework
-- Input/Output:       email_address: user email address, web_password: User password, user_name: username
-- Version:            2.0
-- Changes:            1.0, 2019-06-10, Created (PSP)
--                     2.0, 2019-06-23 (PSP) Security context call updated to use System configuration key value
--                     3.0, 2023-08-09 (PSP) Updated to block updates to Global admin users - if done by a non-Global Admin user (HLP-5501) 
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
        gom_write_log('HALO_CREATE_USER: Non-admin tried to create Admin user - process cancelled .. User: ' ||(v('APP_USER')));
        raise_application_error(-20001, 'You are not allowed to modify a user with Global Admin privileges - please contact your system admin. for assistance.'
        );
        return;
    else
        apex_util.create_user(
            p_email_address => email_address,
            p_web_password  => web_password,
            p_user_name     => user_name
        );
    end if;

end;
/

