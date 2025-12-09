-- liquibase formatted sql
-- changeset HALO:1764246563703 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\user_management_update.sql
-- sqlcl_snapshot src/database/halo/procedures/user_management_update.sql:null:5c193efb1d14933b9d7bf6f7b98ba17b4e17a0ff:create

create or replace procedure halo.user_management_update /******************************************************************************************************************
File Name     : USER_MANAGEMENT_UPDATE
Purpose       : To import User JSON data to HALO DB using restful function as part of HALO 2.3 Release
Input         : JSON Format data
******************************************************************************************************************/ (
    p_json_text   in varchar2,
    p_tenant_id   in number,
    p_status_code out number,
    p_resp        out varchar2
) as

    v_json_text     varchar2(4000);
    v_user_login_id varchar2(255);
    v_resp          varchar2(4000);
    v_status_code   number;
    v_sqlerrm       varchar2(4000);
    v_tenant_id     number;
begin
    v_json_text := p_json_text;
    v_tenant_id := p_tenant_id;
    halo.halo_ctx.set_halo_entity_id(v_tenant_id);
    for case_rec in (
        select
            *
        from
            json_table ( to_clob(v_json_text), '$[*]'
                columns (
                    user_login_id varchar2 path '$.userLoginID',
                    full_name varchar2 path '$.userFullName',
                    region varchar2 path '$.userRegion',
                    territory varchar2 path '$.userTerritory',
                    allow_email number path '$.allowEmail',
                    organisation varchar2 path '$.userOrganisation',
                    email varchar2 path '$.userEmail',
                    phone varchar2 path '$.userPhone',
                    fax varchar2 path '$.userFax',
                    mobile varchar2 path '$.userMobile',
                    address varchar2 path '$.userAddress',
                    user_locked number path '$.lockUser',
                    user_type number path '$.userType',
                    enable_notes number path '$.enableNotes',
                    tls number path '$.enforceTLS',
                    allow_assign number path '$.allowAssign',
                    user_level number path '$.userLevel',
                    max_assign number path '$.maxAssign',
                    default_lang varchar2 path '$.defaultLanguage',
                    default_country varchar2 path '$.defaultCountry',
                    deleted number path '$.deleted'
                )
            )
    ) loop
        update gom_users
        set
            user_fullname = nvl(case_rec.full_name, user_fullname),
            user_region_id = nvl((
                select
                    region_id
                from
                    view_regions
                where
                    upper(case_rec.region) = upper(region)
            ),
                                 user_region_id),
            user_territory_id = nvl((
                select
                    territory_id
                from
                    view_territories
                where
                    upper(case_rec.territory) = upper(territory)
            ),
                                    user_territory_id),
            user_lastchanged = current_timestamp,
            email_notification = nvl(case_rec.allow_email, email_notification),
            user_orgentity = nvl((
                select
                    orgentities_id
                from
                    gom_orgentities
                where
                        upper(orgentities_name) = upper(case_rec.organisation)
                    and rownum = 1
            ),
                                 user_orgentity),
            user_email =
                case
                    when regexp_like ( case_rec.email,
                                       '[a-zA-Z0-9._%-]+@[a-zA-Z0-9._%-]+\.[a-zA-Z]{2,4}' ) then
                        case_rec.email
                    else
                        user_email
                end,
            user_phone = nvl(case_rec.phone, user_phone),
            user_fax = nvl(case_rec.fax, user_fax),
            user_mobile = nvl(case_rec.mobile, user_mobile),
            user_comment = nvl(case_rec.address, user_comment),
            user_locked = nvl(case_rec.user_locked, user_locked),
            user_type = nvl(case_rec.user_type, user_type),
            workflow_notes = nvl(case_rec.enable_notes, workflow_notes),
            enforce_tls = nvl(case_rec.tls, enforce_tls),
            user_allowassign = nvl(case_rec.allow_assign, user_allowassign),
            user_level = nvl(case_rec.user_level, user_level),
            user_max_assign = nvl(case_rec.max_assign, user_max_assign),
            last_modified_date = current_timestamp,
            entity_id = nvl(v_tenant_id, entity_id),
            default_lang = nvl(case_rec.default_lang, default_lang),
            default_country = nvl(case_rec.default_country, default_country),
            deleted = nvl(case_rec.deleted, deleted)
        where
            upper(user_login_id) = upper(case_rec.user_login_id);

        update gom_user_entities
        set
            user_orgentity_id = nvl((
                select
                    orgentities_id
                from
                    gom_orgentities
                where
                        orgentities_name = case_rec.organisation
                    and rownum = 1
            ), user_orgentity_id)
        where
            user_id = (
                select
                    user_id
                from
                    gom_users
                where
                    upper(user_login_id) = upper(case_rec.user_login_id)
            );

        update gom_user_other_organizations
        set
            orgentity_id = nvl((
                select
                    orgentities_id
                from
                    gom_orgentities
                where
                        orgentities_name = case_rec.organisation
                    and rownum = 1
            ), orgentity_id)
        where
            user_id = (
                select
                    user_id
                from
                    gom_users
                where
                    upper(user_login_id) = upper(case_rec.user_login_id)
            );

        v_user_login_id := case_rec.user_login_id;
        v_status_code := 200;
    end loop;

--Creating response in required JSON format
    begin
        select
                json_object(
                    'success' value 'TRUE',
                            'message' value 'User(s) Updated Successfully',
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
            upper(user_login_id) = upper(v_user_login_id);

        v_resp := 'User updated.';
    exception
        when no_data_found then
            v_status_code := 400;
            v_resp := 'No user found with the specified login ID.';/*
                select JSON_OBJECT('success' value 'FALSE' , 
                                'message' value 'User(s) Update Failed with message: ' || v_sqlerrm) 
                INTO v_resp 
                from dual;*/
        when others then
            v_status_code := 500;
            v_resp := 'Internal server error.';
            v_sqlerrm := sqlerrm;/*
                select JSON_OBJECT('success' value 'FALSE' , 
                                'message' value 'User(s) Update Failed with message: ' || v_sqlerrm) 
                INTO v_resp 
                from dual;*/
    end;

    p_status_code := v_status_code;
    p_resp := v_resp;
    commit;
exception
    when others then
        p_status_code := 500;
        p_resp := sqlerrm;
        gom_write_log('ERROR: HALO_EDIT_MOBILE_USER: Unexpected error ' || sqlerrm);
end user_management_update;
/

