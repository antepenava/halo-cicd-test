-- liquibase formatted sql
-- changeset HALO:1764243456476 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_create_burn_link.sql
-- sqlcl_snapshot src/database/halo/functions/gom_create_burn_link.sql:null:26748d7f2646e977b14155ad8628b1c26a2e7691:create

create or replace function halo.gom_create_burn_link (
    p_user_login_id    in varchar2,
    p_task_instance_id in number,
    p_page             in varchar2 default '141'
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            This function creates and returns a "burn link" (one-time usage link to a specific HALO PV record) 
-- Input/Output:       p_user_login_id: The user who should receive the link (the value is used to encrypt the burn link), The instance to which the user should get a temporary access 
-- Changes:            1.0, PSP, HALO 2.2 New function 
--                     2.0, PSP, HALO 2.3.2 Added Page parameter 
--                     3.0, PSP, HLP-7450, Added support for Entity_id (multi-tenant feature) 
------------------------------------------------ 
    l_hash       varchar2(255);
    l_user_key   varchar2(1000);
    l_burn_link  varchar2(1000);
    l_id         number;
    l_user_email gom_users.user_email%type;
begin
    if p_user_login_id is not null then
        apex_util.set_security_group_id(apex_util.find_security_group_id(gom_get_common_profile_value('Core config', 'Workspace')));
        l_user_key := dbms_random.string('A', 20);
        begin
            select
                user_email
            into l_user_email
            from
                gom_users
            where
                upper(user_login_id) = upper(p_user_login_id);

        exception
            when no_data_found then
                return 'User email is not configured for ' || p_user_login_id;
        end;

        l_hash := gom_encrypt(l_user_key
                              || p_user_login_id || to_char(p_task_instance_id)); -- Create hash with combined username and code - this is used during authentication to match the code with the hash (this ensures that the stored hash itself is not sufficient to login) 
        insert into gom_burn_links (
            id,
            user_login_id,
            created,
            used,
            hash
        ) values ( gom_burn_links_seq.nextval,
                   p_user_login_id,
                   current_timestamp,
                   null,
                   l_hash ); 
        /* OBS - we use the apex_mail config. deliberately, since other session state paramters picking the URL do not work outside APEX sessions - causing this to fail when triggered backend */
        l_burn_link := apex_mail.get_instance_url
                       || 'f?p='
                       || gom_get_common_profile_value('Core config', 'Application Id')
                       || ':'
                       || p_page
                       || '::APEX_AUTHENTICATION%3DHALO_LIGHT_AUTHENTICATION:NO:RP:P'
                       || p_page
                       || '_BURN_LINK,P'
                       || p_page
                       || '_USER_NAME,P'
                       || p_page
                       || '_TASK_INSTANCE_ID,P'
                       || p_page
                       || '_ENTITY_ID:'
                       || l_user_key
                       || ','
                       || p_user_login_id
                       || ','
                       || p_task_instance_id
                       || ','
                       || sys_context('halo_ctx', 'HALO_ENTITY_ID');

    end if;

    return l_burn_link;
end;
/

