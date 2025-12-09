-- liquibase formatted sql
-- changeset HALO:1764246563238 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\user_management_create.sql
-- sqlcl_snapshot src/database/halo/procedures/user_management_create.sql:null:587f3314c7226bbfd1f06d28498d8a965a07c183:create

create or replace procedure halo.user_management_create (
    p_json_text   in varchar2,
    p_tenant_id   in number,
    p_status_code out number,
    p_resp        out varchar2
) as
   /******************************************************************************************************************
   File Name     : HALO_CREATE_MOBILE_USER
   Purpose       : To import User JSON data to HALO DB using restful function as part of HALO 2.3 Release
   Input         : JSON Format data
   ******************************************************************************************************************/
    v_json_text      varchar2(4000);
    l_json_text      varchar2(4000);
    v_user_orgentity number;
    v_user_id        number;
    v_resp           varchar2(4000);
    v_apex_util_resp varchar2(4000);
    v_signature      varchar2(1000);
    v_s3_key         varchar2(255);
    v_sqlerrm        varchar2(4000);
    v_tenant_id      number;
    v_userloginid    number;
begin
    v_json_text := p_json_text;
    v_tenant_id := p_tenant_id;
    v_s3_key := dbms_random.string('X', 16);
    begin
        select
            master_id
        into v_user_orgentity
        from
            gom_process_master
        where
            master_url = 'MOBILE_USERS';

    exception
        when others then
            v_user_orgentity := null;
    end;

    halo.halo_ctx.set_halo_entity_id(v_tenant_id);
    for case_rec in (
        select
            *
        from
            json_table ( to_clob(v_json_text), '$[*]'
                columns (
                    userlogin varchar2 path '$.userLoginID',
                    full_name varchar2 path '$.userFullName',
                    region varchar2 path '$.userRegion',
                    territory varchar2 path '$.userTerritory',
                    allow_email number path '$.allowEmail',
                    organisation varchar2 path '$.userOrganisation',
                    email varchar2 path '$.userEmail',
                    address varchar2 path '$.userAddress',
                    user_type number path '$.userType',
                    enable_notes number path '$.enableNotes',
                    phone varchar2 path '$.userPhone',
                    mobile varchar2 path '$.userMobile',
                    fax varchar2 path '$.userFax',
                    tls number path '$.enforceTLS',
                    allow_assign number path '$.allowAssign',
                    user_level number path '$.userLevel',
                    max_assign number path '$.maxAssign',
                    lock_user number path '$.lockUser',
                    default_lang varchar2 path '$.defaultLanguage',
                    default_country varchar2 path '$.defaultCountry',
                    send_password number path '$.sendPassword'
                )
            )
    ) loop
        begin
            insert into gom_users (
                user_id,
                user_login_id,
                user_fullname,
                user_region_id,
                user_territory_id,
                user_createtime,
                user_lastchanged,
                email_notification,
                user_orgentity,
                user_email,
                user_phone,
                user_mobile,
                user_fax,
                user_comment,
                user_locked,
                user_type,
                workflow_notes,
                enforce_tls,
                user_allowassign,
                user_level,
                user_max_assign,
                user_s3_key,
                entity_id,
                default_lang,
                default_country
            ) values ( gom_user_seq.nextval,
                       nvl(case_rec.userlogin, case_rec.email),     -- USER_LOGIN_ID
                       case_rec.full_name,                           -- USER_FULLNAME
                       case
                           when case_rec.region is not null then    -- USER_REGION_ID
                               (
                                   select
                                       region_id
                                   from
                                       view_regions
                                   where
                                       upper(case_rec.region) = upper(region)
                               )
                           else
                               null
                       end,
                       case
                           when case_rec.territory is not null then -- USER_TERRITORY_ID
                               (
                                   select
                                       territory_id
                                   from
                                       view_territories
                                   where
                                       upper(case_rec.territory) = upper(territory)
                               )
                           else
                               null
                       end,
                       current_timestamp,                            -- USER_CREATETIME
                       current_timestamp,                            -- USER_LASTCHANGED
                       nvl(case_rec.allow_email, 0),                -- EMAIL_NOTIFICATION
                       case                                          -- USER_ORGENTITY
                           when case_rec.organisation is not null then
                               (
                                   select
                                       orgentities_id
                                   from
                                       gom_orgentities
                                   where
                                           upper(orgentities_name) = upper(case_rec.organisation)
                                       and rownum = 1
                               )
                           else
                               (
                                   select
                                       root_orgentity_id
                                   from
                                       gom_halo_entities
                                   where
                                           entity_id = v_tenant_id
                                       and rownum = 1
                               )
                       end,
                       case
                           when regexp_like ( case_rec.email,
                                              '[a-zA-Z0-9._%-]+@[a-zA-Z0-9._%-]+\.[a-zA-Z]{2,4}' ) then
                               case_rec.email
                           else
                               null
                       end, -- USER_EMAIL
                       case_rec.phone,                               -- USER_PHONE
                       case_rec.mobile,                              -- USER_MOBILE
                       case_rec.fax,                                 -- USER_FAX
                       case_rec.address,                             -- USER_COMMENT
                       nvl(case_rec.lock_user, 0),                   -- USER_LOCKED
                       nvl(case_rec.user_type, 1),                  -- USER_TYPE
                       nvl(case_rec.enable_notes, 1),               -- WORKFLOW_NOTES
                       nvl(case_rec.tls, 0),                        -- ENFORCE_TLS
                       nvl(case_rec.allow_assign, 0),               -- USER_ALLOWASSIGN
                       nvl(case_rec.user_level, 1),                 -- USER_LEVEL
                       case_rec.max_assign,                          -- USER_MAX_ASSIGN
                       gom_encrypt(v_s3_key),                       -- USER_S3_KEY
                       v_tenant_id,                                  -- ENTITY_ID
                       case_rec.default_lang,                        -- DEFAULT_LANG
                       case_rec.default_country                      -- DEFAULT_COUTNRY
                        ) returning user_id into v_user_id;

            commit;
            select
                gom_encrypt(application_group_id || nvl(case_rec.userlogin, case_rec.email))
            into v_signature
            from
                apex_applications
            where
                    workspace_display_name = 'HALO'
                and rownum = 1;

            apex_web_service.g_request_headers.delete();
            apex_web_service.g_request_headers(1).name := 'USERNAME';
            apex_web_service.g_request_headers(1).value := nvl(case_rec.userlogin, case_rec.email);

            apex_web_service.g_request_headers(2).name := 'EMAIL';
            apex_web_service.g_request_headers(2).value := case_rec.email;
            apex_web_service.g_request_headers(3).name := 'PW';
            apex_web_service.g_request_headers(3).value := gom_encrypt(v_s3_key);
            apex_web_service.g_request_headers(4).name := 'SIGNATURE';
            apex_web_service.g_request_headers(4).value := v_signature;
            apex_web_service.g_request_headers(5).name := 'ENTITYID';
            apex_web_service.g_request_headers(5).value := v_tenant_id;
            apex_web_service.g_request_headers(6).name := 'User-Agent';
            apex_web_service.g_request_headers(6).value := 'APEX';
            v_apex_util_resp := apex_web_service.make_rest_request(
                p_url         => owa_util.get_cgi_env('REQUEST_PROTOCOL')
                         || '://'
                         || owa_util.get_cgi_env('HTTP_HOST')
                         || '/ords/halo/internal/CreateHALOUser',
                p_http_method => 'POST',
                p_wallet_path => gom_get_common_profile_value('Oracle Wallet', 'Path')
            );

            gom_write_log('USER_MANAGEMENT_CREATE: User created ' || nvl(case_rec.userlogin, case_rec.email));
        exception
            when others then
                p_status_code := 500;
                p_resp := '{"message": "Error when inserting into GOM_USERS: '
                          || sqlerrm
                          || dbms_utility.format_error_backtrace
                          || '."}';
                return;
        end;

        begin
            insert into gom_user_entities (
                entity_id,
                user_id,
                created_date,
                user_orgentity_id,
                last_modified_date
            ) values ( v_tenant_id,
                       v_user_id,
                       current_timestamp,
                       case
                           when case_rec.organisation is not null then
                               (
                                   select
                                       orgentities_id
                                   from
                                       gom_orgentities
                                   where
                                           upper(orgentities_name) = upper(case_rec.organisation)
                                       and rownum = 1
                               )
                           else
                               (
                                   select
                                       root_orgentity_id
                                   from
                                       gom_halo_entities
                                   where
                                           entity_id = v_tenant_id
                                       and rownum = 1
                               )
                       end,
                       current_timestamp );

        exception
            when others then
                p_status_code := 500;
                p_resp := '{"message": "Error when inserting entity: '
                          || sqlerrm
                          || '."}';
                return;
        end;

        begin
            insert into gom_user_other_organizations (
                user_id,
                orgentity_id,
                last_modified_date,
                entity_id
            ) values ( v_user_id,
                       case
                           when case_rec.organisation is not null then
                               (
                                   select
                                       orgentities_id
                                   from
                                       gom_orgentities
                                   where
                                           upper(orgentities_name) = upper(case_rec.organisation)
                                       and rownum = 1
                               )
                           else
                               (
                                   select
                                       root_orgentity_id
                                   from
                                       gom_halo_entities
                                   where
                                           entity_id = v_tenant_id
                                       and rownum = 1
                               )
                       end,
                       current_timestamp,
                       v_tenant_id );

        exception
            when others then
                p_status_code := 500;
                p_resp := '{"message": "Error while updating GOM_USER_OTHER_ORGANIZATIONS: '
                          || sqlerrm
                          || '."}';
                return;
        end;

        if case_rec.send_password = 1 then
            begin
            --Sharing password via email
            /*  -- APEX_MAIL password is unconfigured; has been replaced with David Lomax' mail utility below
                apex_mail.send (
                    p_to        => case_rec.EMAIL,
                    p_from      => GOM_GET_COMMON_PROFILE_VALUE('Core config', 'Sender email address'),
                    p_body      => 'User Name: '||case_rec.NAME||CHR(10)||'Password :' || v_s3_key,
                    p_body_html => 'User Name: '||case_rec.NAME||CHR(10)||'Password :' || v_s3_key,
                    p_subj      => 'User Login Details');
                APEX_MAIL.push_queue;
            */
                halo.halo_ctx.set_halo_entity_id(1);                                                                                                      -- Temporarily setting tenant 1 to send an e-mail

                halo_mail.send_mail(
                    p_to       => case_rec.email,
                    p_from     => gom_get_common_profile_value('Core config', 'Sender email address'),
                    p_subject  => 'User Login Details',
                    p_text_msg => 'User Login ID: '
                                  || nvl(case_rec.userlogin, case_rec.email)
                                  || chr(10)
                                  || ', Password: '
                                  || v_s3_key
                );

                halo.halo_ctx.set_halo_entity_id(v_tenant_id);
            exception
                when others then
                    p_status_code := 500;
                    p_resp := '{Error during sending of e-mail: '
                              || sqlerrm
                              || '}';
                    return;
            end;
        end if;

    end loop;

   --Creating response in required JSON format
    begin
        select
                json_object(
                    'success' value 'TRUE',
                            'message' value 'User(s) Created Successfully',
                            'data' value
                        json_object(
                            'USER_ID' value user_id,
                            'USER_LOGIN_ID' value user_login_id,
                            'USER_FULLNAME' value user_fullname,
                            'USER_REGION_ID' value user_region_id,
                            'USER_TERRITORY_ID' value user_territory_id,
                                    'USER_CREATETIME' value user_createtime,
                            'USER_LASTCHANGED' value user_lastchanged,
                            'USER_LASTLOGGEDIN' value user_lastloggedin,
                            'EMAIL_NOTIFICATION' value email_notification,
                            'USER_S3_ID' value user_s3_id,
                                    'USER_S3_USERNAME' value user_s3_username,
                            'USER_ORGENTITY' value user_orgentity,
                            'USER_EMAIL' value user_email,
                            'USER_PHONE' value user_phone,
                            'USER_FAX' value user_fax,
                                    'USER_MOBILE' value user_mobile,
                            'USER_COMMENT' value user_comment,
                            'USER_LOCKED' value user_locked,
                            'USER_TYPE' value user_type,
                            'WORKFLOW_NOTES' value workflow_notes,
                                    'DELETED' value deleted,
                            'ENFORCE_TLS' value enforce_tls,
                            'USER_ALLOWASSIGN' value user_allowassign,
                            'USER_LEVEL' value user_level,
                            'DEFAULT_LANG' value default_lang,
                                    'DEFAULT_COUNTRY' value default_country
                        returning clob)
                returning clob)
            resp
        into v_resp
        from
            gom_users
        where
            user_id = v_user_id;

        v_resp := 'User created successfully.';
    exception
        when others then
            v_sqlerrm := to_char(sqlerrm);
            select
                json_object(
                    'success' value 'FALSE',
                            'message' value 'User(s) Creation Failed with message:'
                                            || v_sqlerrm
                                            || ', '
                                            || to_char(v_user_id)
                )
            into v_resp
            from
                dual;

            v_resp := 'Failed to create user.';
    end;

    p_resp := v_resp;
    p_status_code := 200;
    commit;
exception
    when dup_val_on_index then
        p_status_code := 400;
        p_resp := 'A user with the requested user name already exists.';
        gom_write_log('ERROR:  HALO_CREATE_MOBILE_USER:' || sqlerrm);
    when others then
        p_status_code := 500;
        p_resp := 'Internal server error; ' || sqlerrm;
        gom_write_log('ERROR:  HALO_CREATE_MOBILE_USER: Unexpected error ' || sqlerrm);
end user_management_create;
/

