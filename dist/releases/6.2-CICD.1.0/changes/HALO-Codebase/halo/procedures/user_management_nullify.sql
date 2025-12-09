-- liquibase formatted sql
-- changeset HALO:1764246563397 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\user_management_nullify.sql
-- sqlcl_snapshot src/database/halo/procedures/user_management_nullify.sql:null:514026979423bae9482a5b58baa4f6fa8d39b86e:create

create or replace procedure halo.user_management_nullify
/******************************************************************************************************************
File Name     : USER_MANAGEMENT_NULLIFY
Purpose       : To import User JSON data to HALO DB using restful function as part of HALO 2.3 Release
Input         : JSON Format data
******************************************************************************************************************/ (
    p_json_text   in clob,
    p_tenant_id   in number,
    p_status_code out number,
    p_resp        out varchar2
) as

    v_json_text     clob;
    v_resp          varchar2(4000);
    v_status_code   number;
    v_user_id       number;
    v_user_login_id varchar2(300);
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
            json_table ( v_json_text, '$[*]'
                columns (
                    user_login_id varchar2 path '$.userLoginID'
                )
            )
    ) loop
        v_user_login_id := case_rec.user_login_id;
        select
            user_id
        into v_user_id
        from
            gom_users
        where
            upper(user_login_id) = upper(case_rec.user_login_id);

        update gom_users
        set
            user_lastchanged = current_timestamp,
            deleted = 1,
            last_modified_date = current_timestamp
        where
            user_id = v_user_id;

        update gom_user_entities
        set
            nullified_date = current_timestamp,
            last_modified_date = current_timestamp
        where
            user_id = v_user_id;

    end loop;

    v_status_code := 200;
    select
        json_object(
            'message' value 'User deleted.',
            'userLoginID' value user_login_id
        returning clob)
    into v_resp
    from
        gom_users
    where
        user_id = v_user_id;

    p_status_code := v_status_code;
    p_resp := v_resp;
    commit;
exception
    when no_data_found then
        p_status_code := 400;
        select
            json_object(
                'message' value 'No user with the specified login ID found.',
                'userLoginID' value v_user_login_id
            returning clob)
        into v_resp
        from
            dual;

        p_resp := v_resp;
        gom_write_log('ERROR: USER_MANAGEMENT_NULLIFY: ' || sqlerrm);
    when others then
        p_status_code := 500;
        select
            json_object(
                'message' value 'Internal server error.',
                'userLoginID' value v_user_login_id
            returning clob)
        into v_resp
        from
            dual;

        p_resp := v_resp;
        gom_write_log('ERROR: USER_MANAGEMENT_NULLIFY: Unexpected error ' || sqlerrm);
end user_management_nullify;
/

