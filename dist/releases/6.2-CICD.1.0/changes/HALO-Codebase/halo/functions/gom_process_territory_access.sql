-- liquibase formatted sql
-- changeset HALO:1764246097853 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_process_territory_access.sql
-- sqlcl_snapshot src/database/halo/functions/gom_process_territory_access.sql:null:99ee3988c9dce777478f83f59138eec58b26a8b8:create

create or replace function halo.gom_process_territory_access (
    p_process_id    in varchar2,
    p_territory_id  in varchar2 default null,
    p_user_login_id in varchar2
) return number is 
------------------------------------------------ 
-- Purpose:            Validates if a user is assigned to a specific Process (via user groups) and territory. Return 1 if true, 0 if false. 
--                     The validation is based on the users Group assignments (Roles) + the territories assigned to the user via 
--                     the users Organizational entity. If the users Organizational entity list of territories is blank, all territories are accepted. 
-- Input/Output:       p_process_id: The Id for the process to check 
--                     p_territory_id: The Id for the territory to check 
--                     p_uesr_id: The Id for the user to check 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, 2018-02-03 Created (PSP) 
--                     2.0, 2019-06-22 Corrected error in territories filter (handle blank territories) 
--                     3.0, 2020-03-29 (PSP) Updated to use gom_process_master_x_territory instead of gom_orgentity_x_territory (HALO 2.2.)  
--                     4.0, 2022-03-10 (PSP) Updated with HALO 4.0 access policies (GOM_USER_OTHER_ORGANIZATIONS)
------------------------------------------------  
    access_type number;
begin 
 -- 0 = no access, 1 = access 
 -- If group_id is blank, the function will look through all groups assigned to the user. 

    select
        nvl(
            max(1),
            0
        )
    into access_type
    from
             gom_users_in_groups guig -- Get all user group/territory rights 
        join gom_usergroups ug on ug.usergroup_id = guig.users_in_groups_usergroup_id
                                  and guig.users_in_groups_user_id = p_user_login_id
        left join (
            select
                territory_id
            from
                view_user_organization_access_list_terr
            where
                user_login_id = p_user_login_id
        )              territories on 1 = 1
    where -- check if match on user/group/territory  
        ( ( ug.usergroup_processid = p_process_id
            or p_process_id is null ) -- If process_id is blank then accept any group 
          and ( p_territory_id = territories.territory_id
                or ( territories.territory_id is null
                     or p_territory_id is null ) ) );

    return access_type;
end;
/

