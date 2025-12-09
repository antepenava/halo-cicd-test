-- liquibase formatted sql
-- changeset HALO:1764246490839 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_grant_role.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_grant_role.sql:null:19a9886e6421d2c14dd1a58831944d0e5a236a1d:create

create or replace procedure halo.gom_grant_role (
    user_group_id in number,
    user_login_id varchar2
) is 
------------------------------------------------ 
-- Purpose:            Grant role to user 
-- Input/Output:        
-- Version:            1.0 
-- Changes:            1.0, Created (PSP) 2019-08-06 
------------------------------------------------  

begin
    apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
    insert into gom_users_in_groups (
        users_in_groups_user_id,
        users_in_groups_usergroup_id,
        users_in_groups_territory,
        users_in_groups_readonly
    ) values ( user_login_id,
               user_group_id,
               null,
               null );

exception
    when others then
        gom_write_log('ERROR: GOM_GRANT_ROLE failed ' || sqlerrm);
end;
/

