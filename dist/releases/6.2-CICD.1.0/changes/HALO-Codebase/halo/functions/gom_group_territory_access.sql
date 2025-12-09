-- liquibase formatted sql
-- changeset HALO:1764246096514 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_group_territory_access.sql
-- sqlcl_snapshot src/database/halo/functions/gom_group_territory_access.sql:null:15756ad5715d1c6fdc1b838b9677cefe8d83184f:create

create or replace function halo.gom_group_territory_access (
    p_group_id     in varchar2,
    p_territory_id in varchar2 default null,
    p_user_id      in varchar2
) return number is 
------------------------------------------------ 
-- Purpose:            Validates if a user is assigned to a specific User Group and territory. Return 1 if true, 0 if false. 
--                     The validation is based on the users Group assignments (Roles) + the territories assigned to the user via 
--                     the users Organizational entity. If the users Organizational entity list of territories is blank, all territories are accepted. 
--                     The function is used by GOM_USER_TASK_ACCESS 
-- Input/Output:       p_group_id: The Id for the group to check 
--                     p_territory_id: The Id for the territory to check 
--                     p_uesr_id: The Id for the user to check 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
--                     2.0, 2020-03-29 (PSP): Replaced gom_orgentity_x_territory with gom_process_master_x_territory  (HALO 2.2) 
--                     3.0, 2022-03-10 (PSP) Updated with HALO 4.0 access policies (GOM_USER_OTHER_ORGANIZATIONS)
------------------------------------------------  
    access_type number;
begin 
 -- 0 = no access, 1 = access 
 -- If group_id is blank, the function will look through all groups assigned to the user. 

    if gom_user_is_admin() = 1 then -- Admin = access all 
        access_type := 1;
    else
        select
            nvl(
                max(1),
                0
            )
        into access_type
        from
                 gom_users_in_groups guig -- Get all user group/territory rights 
            join gom_usergroups ug on ug.usergroup_id = guig.users_in_groups_usergroup_id
                                      and guig.users_in_groups_user_id = p_user_id
            left join (
                select
                    territory_id
                from
                    view_user_organization_access_list_terr
                where
                    user_login_id = p_user_id
            )              territories on 1 = 1
        where -- check if match on user/group/territory send to the function 
            ( guig.users_in_groups_usergroup_id = nvl(p_group_id, guig.users_in_groups_usergroup_id) -- If group_id is blank then accept any group 
              and ( p_territory_id = territories.territory_id
                    or p_territory_id is null
                    or territories.territory_id is null ) );

    end if;

    return access_type;
end;
/

