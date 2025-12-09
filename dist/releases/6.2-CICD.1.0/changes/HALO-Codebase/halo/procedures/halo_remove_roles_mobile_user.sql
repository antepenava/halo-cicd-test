-- liquibase formatted sql
-- changeset HALO:1764324984143 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\halo_remove_roles_mobile_user.sql
-- sqlcl_snapshot src/database/halo/procedures/halo_remove_roles_mobile_user.sql:null:5cd10a5773272ffac4d400d51fa6164362e7576f:create

create or replace procedure halo.halo_remove_roles_mobile_user (
    p_json_text   in clob,
    p_tenant_id   in number,
    p_status_code out number,
    p_resp        out varchar2
) as
   /******************************************************************************************************************
   File Name     : HALO_REMOVE_ROLES_MOBILE_USER
   Purpose       : Remove user roles from halo.
   Input         : JSON Format data
   ******************************************************************************************************************/
    v_json_text          clob;
    v_tenant_id          number;
    v_user_role_id_count number;
    v_userloginid        varchar2(255);
    v_response           json_array_t := json_array_t(); -- Initialize JSON array
    v_role_obj           json_object_t;
    type userroleid_table is
        table of number;
    v_processed_role_ids userroleid_table := userroleid_table();
begin
    -- Assign input parameters to local variables
    v_json_text := p_json_text;
    v_tenant_id := p_tenant_id;

    -- Set the tenant context
    halo.halo_ctx.set_halo_entity_id(v_tenant_id);

    -- Extract userLoginID from JSON with error handling
    select
        json_value(v_json_text, '$.userLoginID')
    into v_userloginid
    from
        dual;
 
-- Check if user exists
    begin
        select
            users_in_groups_user_id
        into v_userloginid
        from
            gom_users_in_groups
        where
            upper(trim(users_in_groups_user_id)) = upper(trim(v_userloginid));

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

    -- Process each USER_ROLE_ID from JSON input
    for case_rec in (
        select
            value as userroleid
        from
            json_table ( v_json_text, '$.userroleid[*]'
                columns (
                    value number path '$'
                )
            )
    ) loop  
        -- Skip duplicate USER_ROLE_ID
        if case_rec.userroleid member of v_processed_role_ids then
            continue;
        else
            -- Add USER_ROLE_ID to the processed list
            v_processed_role_ids.extend;
            v_processed_role_ids(v_processed_role_ids.count) := case_rec.userroleid;
        end if;

        begin
            -- Check if the user role exists
            select
                count(*)
            into v_user_role_id_count
            from
                gom_users_in_groups
            where
                    users_in_groups_usergroup_id = case_rec.userroleid
                and upper(users_in_groups_user_id) = upper(v_userloginid);

            -- If the role exists, delete it and append success message
            if v_user_role_id_count = 1 then
                delete from gom_users_in_groups
                where
                        users_in_groups_usergroup_id = case_rec.userroleid
                    and upper(users_in_groups_user_id) = upper(v_userloginid);

                v_role_obj := json_object_t();
                v_role_obj.put('USER_ROLE_ID', case_rec.userroleid);
                v_role_obj.put('MESSAGE', 'The role Id removed successfully');
                v_response.append(v_role_obj);
            else
                -- Append error message if role does not exist
                v_role_obj := json_object_t();
                v_role_obj.put('USER_ROLE_ID', case_rec.userroleid);
                v_role_obj.put('MESSAGE', 'This role does not exist');
                v_response.append(v_role_obj);
            end if;

        exception
            when others then
                gom_write_log('Unexpected error for USER_LOGIN_ID='
                              || v_userloginid
                              || ', USER_ROLE_ID='
                              || case_rec.userroleid
                              || ', Error: ' || sqlerrm);
        end;

    end loop;

    -- Final JSON response construction
    v_role_obj := json_object_t();
    v_role_obj.put('USER_LOGIN_ID', v_userloginid);
    v_role_obj.put('USER_ROLE_IDS', v_response);

    -- Assign final response
    p_resp := v_role_obj.to_string();
    p_status_code := 200; -- Success status code

    commit;
exception
    when others then
        -- Rollback on error and set response
        rollback;
        p_status_code := 500; -- Internal Server Error
        p_resp := 'Unexpected error occurred: ' || sqlerrm;
        gom_write_log('ERROR: HALO_REMOVE_ROLES_MOBILE_USER: ' || sqlerrm);
end halo_remove_roles_mobile_user;
/

