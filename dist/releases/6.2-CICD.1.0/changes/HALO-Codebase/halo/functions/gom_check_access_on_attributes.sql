-- liquibase formatted sql
-- changeset HALO:1764324112171 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_check_access_on_attributes.sql
-- sqlcl_snapshot src/database/halo/functions/gom_check_access_on_attributes.sql:null:31a6acebd3c586dd93ba4a8768b62610db361f96:create

create or replace function halo.gom_check_access_on_attributes (
    p_orgentity_id in number default null,
    p_study_id     in number default null,
    p_product_id   in number default null,
    p_territory_id in number default null,
    p_user_id      in varchar2 default null
) return number is  
------------------------------------------------  
-- Purpose:            This function checks the users access on a specific set of org entity, study, territory, product and assignee (P_USER_ID). OBS: This function is contextual to the execution scope - if run from inside a process record, it uses the filters on that record 
-- Input/Output:       1 = access, 0 = no access  
-- Changes:            1.0, 2018-02-03 (PSP) Created  
--                     2.0, 2019-06-22 (PSP) Added filter on Organizational entity admin (if this role is assigned access to all org. entities is granted)  
--                     3.0, 2019-07-30 (PSP) Org entity filter updated to support configuration of multiple agreed org. entities  
--                     4.0, 2020-03-29 (PSP) (HALO 2.2) Removed check on territory (parameters updated) - this is now handled by dedicated access check for territory (to support multi-territory access filters)  
--                                            Added cross table gom_orgentity_x_orgentity instead of orgentities_x_orgentities column  
--                                            Updated to check access based on the organization of the current record - if no current record, use the current users organization as access filter   
--                                            Territory added  
--                     5.0, 2022-03-10 (PSP) Updated with HALO 4.0 access policies (GOM_USER_OTHER_ORGANIZATIONS)
--                     6.0, 2022-08-22 (PSP) Corrected error in organizational filter (https://insife.atlassian.net/browse/HLP-2124)  
--                       
------------------------------------------------   
    access_type          number;
    product_access       number;
    org_access           number;
    territory_access     number;
    study_access         number;
    assignee_access      number;
    l_current_user       gom_users.user_login_id%type := v('APP_USER');
    l_orgentity_id       number;
    l_orgentity_revision number;
begin  
    -- 0 = no access, 1 = access  
    access_type := 0;
    begin
        select
            master_id master_orgentity_id,
            revision
        into
            l_orgentity_id,
            l_orgentity_revision
        from
            gom_process_master
        where
                master_id = (
                    select
                        master_orgentity_id
                    from
                        gom_process_master
                    where
                            current_revision = 1
                        and master_id = v('P119_MASTER_ID')
                )
            and current_revision = 1;

    exception
        when others then
            l_orgentity_id := null;
            l_orgentity_revision := null;
    end;
  -------------------------------------------    
  -- Check study access  
  -------------------------------------------    
    if p_study_id is null then
        study_access := 1;
    else
        select
            count(1)
        into study_access
        from
            dual
        where
            ( l_orgentity_id is null
              and ( exists (
                select
                    1
                from
                    view_user_organization_access_list_studies
                where
                        user_login_id = l_current_user
                    and study_id is null
            )
                    or ( p_study_id in (
                select
                    study_id
                from
                    view_user_organization_access_list_studies
                where
                    user_login_id = l_current_user
            ) ) ) )
            or ( l_orgentity_id is not null
                 and ( (
                select
                    count(1)
                from
                    gom_orgentity_x_study x
                where
                        x.oxs_orgentityid = l_orgentity_id
                    and x.org_revision = l_orgentity_revision
            ) = 0
                       or p_study_id in (
                select
                    x.oxs_studyid
                from
                    gom_orgentity_x_study x
                where
                        x.oxs_orgentityid = l_orgentity_id
                    and x.org_revision = l_orgentity_revision
            ) ) );

    end if;  
  
    -------------------------------------------    
    -- Product access  
    -------------------------------------------    

    if p_product_id is null then
        product_access := 1;
    else
        select
            count(1)
        into product_access
        from
            dual
        where
            ( l_orgentity_id is null
              and ( exists (
                select
                    1
                from
                    view_user_organization_access_list_products
                where
                        user_login_id = l_current_user
                    and product_id is null
            )
                    or ( p_product_id in (
                select
                    product_id
                from
                    view_user_organization_access_list_products
                where
                    user_login_id = l_current_user
            ) ) ) )
            or ( l_orgentity_id is not null
                 and ( (
                select
                    count(1)
                from
                    gom_process_master_x_product x
                where
                        x.gxp_master_id = l_orgentity_id
                    and x.gxp_revision = l_orgentity_revision
            ) = 0
                       or p_product_id in (
                select
                    x.gxp_product_id
                from
                    gom_process_master_x_product x
                where
                        x.gxp_master_id = l_orgentity_id
                    and x.gxp_revision = l_orgentity_revision
            ) ) );

    end if;  
      
    -------------------------------------------    
    -- Territory access  
    -------------------------------------------    

    if p_territory_id is null then
        territory_access := 1;
    else
        select
            count(1)
        into territory_access
        from
            dual
        where
            ( l_orgentity_id is null
              and ( exists (
                select
                    1
                from
                    view_user_organization_access_list_terr
                where
                        user_login_id = l_current_user
                    and territory_id is null
            )
                    or ( p_territory_id in (
                select
                    territory_id
                from
                    view_user_organization_access_list_terr
                where
                    user_login_id = l_current_user
            ) ) ) )
            or ( l_orgentity_id is not null
                 and ( (
                select
                    count(1)
                from
                    gom_process_master_x_territory x
                where
                        x.gxt_master_id = l_orgentity_id
                    and x.gxt_revision = l_orgentity_revision
            ) = 0
                       or p_territory_id in (
                select
                    x.gxt_territory_id
                from
                    gom_process_master_x_territory x
                where
                        x.gxt_master_id = l_orgentity_id
                    and x.gxt_revision = l_orgentity_revision
            ) ) );

    end if;  
  
    
    -------------------------------------------    
    -- Check Organization access  
    -------------------------------------------     
    if p_orgentity_id is null then
        org_access := 1;
    else
        select
            count(1)
        into org_access
        from
            view_user_organization_access_list
        where
                user_login_id = l_current_user
            and orgentity_id = p_orgentity_id;

    end if;  
        
    -- Assignee       
    if p_user_id is null then
        assignee_access := 1;
    else
        select
            count(1)
        into assignee_access
        from
            gom_users
        where
                upper(user_login_id) = upper(l_current_user)
            and ( p_user_id = user_login_id
                  or p_user_id is null );

    end if;

    if
        product_access > 0
        and study_access > 0
        and org_access > 0
        and assignee_access > 0
        and territory_access > 0
    then
        access_type := 1;
    else
        access_type := 0;
    end if;

    return access_type;
end;
/

