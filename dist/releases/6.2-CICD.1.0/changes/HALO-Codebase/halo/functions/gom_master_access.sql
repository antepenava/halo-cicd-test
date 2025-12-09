-- liquibase formatted sql
-- changeset HALO:1764324606716 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_master_access.sql
-- sqlcl_snapshot src/database/halo/functions/gom_master_access.sql:null:75b17aed3083153322180d8cb27748e05f2ba185:create

create or replace function halo.gom_master_access (
    p_process_record_id number,
    p_user_login_id     varchar2 default null,
    p_ignorefactorylock number default 0,
    p_userisadmin       number default 0
) return number is 
------------------------------------------------ 
-- Purpose:            This function checks the users access on a specific master process record. The following properties are checked against the users  
--                     assigned attributes: 
--                            Products (checked against the products in the users organizational entity. Blank = ignore) 
--                            Studies (checked against the studies in the users organizational entity. Blank = ignore) 
--                            Organizational Entity (checked against the users organizational entity. Blank = ignore) 
--                            Territories (checked against the territories in the users organizational entity. Blank = ignore) 
--                            Assignee (checked against the the assignee on the process record. Blank = ignore) 
--                            Admin (if user has the Global Admin role then overrule all other criteria)  
-- Input/Output:       p_process_record_id: The Id for record to check 
-- Changes:            1.0, 2018-02-03 Created (PSP) 
--                     2.0 Updated to use p_user_login_id instead of internal HALO user_id 
--                     3.0 Updated to support multiple agreed organizational entities in the org entity filter. Individual assignment filter moved to gom_user_task_instance_access function. changed to use global items for some calculations. 
--                     4.0 Updated to default to the current user - but allow specifiction of specific users (for backend calls of the function) 
--                     5.0 2020-03-15 PSP, Updated to allow Admin by-pass only when the function is called without p_user_login_id populated. 
--                     6.0, 2020-03-29 PSP, (HALO 2.2) Updated gom_orgentity_x_Territory to gom_process_master_x_territory. Orgentities_x_orgentities replaced with new cross table gom_orgentity_x_orgentity 
--                                          Logic updated to check if the function is called from  process record (i.e. if P119_MASTER_ID is populated - if so, then the access should be checked for that specific record rather than the current user)   
--                     7.0, 2022-03-10 (PSP) Updated with HALO 4.0 access policies (GOM_USER_OTHER_ORGANIZATIONS)
--                     7.1, 2022-05-22 (PSP) Updated with bug fix for user lookup (use user provided in parameter if available) 
--                     7.2, 2022-10-26 (PSP) Updated to check child orgs. when assessing access from an existing record (already checked when checking for specific user) https://insife.atlassian.net/browse/HLP-2647
------------------------------------------------  
    access_type                     number;
    org_access                      number;
    currentrec                      number := v('P119_MASTER_ID');
    l_user_login_id                 gom_users.user_login_id%type := nvl(p_user_login_id,
                                                        v('APP_USER')); -- Use specific user if provided, otherwise use the current / session user 
   
  -- Organization that is used as Grantor (i.e. records must fall within this organization responsibility). This can be the current users organization or the organzation of the current record 
    l_grantor_organization_id       number;
    l_grantor_organization_revision number;
begin 
 
 -- 0 = no access, 1 = access 
    access_type := 0; 
 
  -- If we are within a record form - P119_MASTER_ID is populated - we want to use the organizational entity of the record we are checking  
  -- (i.e. use this logic when the function is called from a process record - but only if a specific user is not provided) 
    if
        currentrec is not null
        and p_user_login_id is null
    then
        begin
            select
                org.master_id,
                org.revision
            into
                l_grantor_organization_id,
                l_grantor_organization_revision
            from
                     gom_process_master gm
                join gom_process_master org on org.master_id = gm.master_orgentity_id
                                               and org.current_revision = 1
                                               and nvl(org.master_deactivated, 0) = 0
            where
                    gm.current_revision = 1
                and gm.master_id = currentrec;

        exception
            when no_data_found then
                l_grantor_organization_id := null; -- Record does not (yet) have an organization filter > continue below to find the relevant grantor organization from the user instead of the record 
                l_grantor_organization_revision := null;
        end;

    end if; 
 
    -- Organization  
    select
        count(1)
    into org_access
    from
        gom_process_master gm
    where
            gm.master_id = p_process_record_id
        and gm.current_revision = 1
        and ( gm.master_orgentity_id is null
              or ( gm.master_orgentity_id in (
            select
                oxo_orgentity_linked_id
            from
                gom_orgentity_x_orgentity
            where
                    oxo_orgentity_id = l_grantor_organization_id
                and oxo_orgentity_revision = l_grantor_organization_revision
        ) )
              or ( l_grantor_organization_id is null
                   and gm.master_orgentity_id in (
            select
                orgentity_id
            from
                view_user_organization_access_list
            where
                user_login_id = l_user_login_id
        ) ) );

    if ( org_access > 0 ) then
        access_type := 1;
    else
        access_type := 0;
    end if;

    return access_type;
end;
/

