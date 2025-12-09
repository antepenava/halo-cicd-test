-- liquibase formatted sql
-- changeset HALO:1764324987386 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\user_management_attach_role.sql
-- sqlcl_snapshot src/database/halo/procedures/user_management_attach_role.sql:null:32c3158749cdc4ee336f6638c1f9cde0322cd124:create

create or replace procedure halo.user_management_attach_role (
    p_json_text   in varchar2,
    p_tenant_id   in number,
    p_status_code out number,
    p_resp        out clob
) as
   /******************************************************************************************************************
   File Name     : HALO_ADD_ROLES_MOBILE_USER
   Purpose       : Add user roles in halo
   Input         : JSON Format data
   ******************************************************************************************************************/
    v_userloginid     varchar2(255);
    v_response        json_array_t := json_array_t();
    v_role_obj        json_object_t := json_object_t();
    v_user_role_count number;
    v_readonly_status number;
begin
    -- Set tenant context
    halo.halo_ctx.set_halo_entity_id(p_tenant_id);
    -- Extract userLoginID from JSON
    v_userloginid := json_value(p_json_text, '$.userLoginID');

    -- Check if user exists
    begin
        select
            user_login_id
        into v_userloginid
        from
            gom_users
        where
            upper(trim(user_login_id)) = upper(trim(v_userloginid));

    exception
        when no_data_found then
            p_status_code := 404;
            p_resp := 'User not found';
            return;
        when others then
            p_status_code := 500;
            p_resp := 'Error during user lookup: ' || sqlerrm;
            return;
    end;

    -- Process roles from JSON array
    for role_rec in (
        select
            userroleid,
            readonly
        from
            json_table ( p_json_text, '$.USERROLES[*]'
                columns (
                    userroleid number path '$.userroleid',
                    readonly number path '$.readonly'
                )
            )
    ) loop
        begin
            -- Check if the role-user combination exists and get current READONLY status
            select
                count(*)
            into v_user_role_count
            from
                gom_users_in_groups
            where
                    users_in_groups_user_id = v_userloginid
                and users_in_groups_usergroup_id = role_rec.userroleid;

            if v_user_role_count = 0 then
                -- Insert new role-user combination
                insert into gom_users_in_groups (
                    users_in_groups_user_id,
                    users_in_groups_usergroup_id,
                    users_in_groups_readonly
                ) values ( v_userloginid,
                           role_rec.userroleid,
                           role_rec.readonly );

                v_role_obj := json_object_t();
                v_role_obj.put('USER_ROLE_ID', role_rec.userroleid);
                v_role_obj.put('READONLY', role_rec.readonly);
                v_role_obj.put('MESSAGE', 'Role added successfully');
                v_response.append(v_role_obj);
            else
                select
                    users_in_groups_readonly
                into v_readonly_status
                from
                    gom_users_in_groups
                where
                        users_in_groups_user_id = v_userloginid
                    and users_in_groups_usergroup_id = role_rec.userroleid;

                     -- Update readonly status if it has changed
                if v_readonly_status != role_rec.readonly then
                    update gom_users_in_groups
                    set
                        users_in_groups_readonly = role_rec.readonly
                    where
                            users_in_groups_user_id = v_userloginid
                        and users_in_groups_usergroup_id = role_rec.userroleid;

                    v_role_obj := json_object_t();
                    v_role_obj.put('USER_ROLE_ID', role_rec.userroleid);
                    v_role_obj.put('READONLY', role_rec.readonly);
                    v_role_obj.put('MESSAGE', 'User readonly status updated successfully');
                    v_response.append(v_role_obj);
                else
                    v_role_obj := json_object_t();
                    v_role_obj.put('USER_ROLE_ID', role_rec.userroleid);
                    v_role_obj.put('READONLY', role_rec.readonly);
                    v_role_obj.put('MESSAGE', 'Role already exists with same READONLY value');
                    v_response.append(v_role_obj);
                end if;

            end if;

        exception
            when others then
                v_role_obj := json_object_t();
                v_role_obj.put('USERROLEID', role_rec.userroleid);
                v_role_obj.put('READONLY', role_rec.readonly);
                v_role_obj.put('MESSAGE', 'Error processing role: ' || sqlerrm);
                v_response.append(v_role_obj);
        end;
    end loop;

    -- Finalize response
    v_role_obj := json_object_t();
    v_role_obj.put('USER_LOGIN_ID', v_userloginid);
    v_role_obj.put('USER_ROLE_IDS', v_response);
    p_resp := v_role_obj.to_string();
    p_status_code := 200; -- Success status code
    commit;
exception
    when others then
        -- Rollback on error and set response
        rollback;
        p_status_code := 500; -- Internal Server Error
        p_resp := 'Unexpected error occurred: ' || sqlerrm;
        gom_write_log('ERROR: HALO_ADD_ROLES_MOBILE_USER: ' || sqlerrm);
end user_management_attach_role;
/

